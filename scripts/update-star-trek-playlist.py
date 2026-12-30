#!/usr/bin/env python3
"""Rewrite Kometa's Star Trek playlist in timeline order, from TVDB data via Sonarr's mirror.

Each story sits at its crew's home year; a one-way trip moves the crew's home year.
TNG, DS9 and Voyager share years, so their episodes and films from 2369 on go in broadcast order.
"""

import json
import sys
from datetime import date
from pathlib import Path
from urllib.request import Request, urlopen

OUTPUT = Path(__file__).resolve().parent.parent / "helm/kometa/files/star-trek.txt"
TODAY = date.today().isoformat()

SERIES = {
    "TOS": 77526,
    "TAS": 73566,
    "TNG": 71470,
    "DS9": 72073,
    "VOY": 74550,
    "ENT": 73893,
    "DIS": 328711,
    "PIC": 364093,
    "LD": 367138,
    "PRO": 385811,
    "SNW": 382389,
    "SFA": 433120,
}

TMP = ("tt0079945", "The Motion Picture")
WRATH_OF_KHAN = ("tt0084726", "The Wrath of Khan")
SEARCH_FOR_SPOCK = ("tt0088170", "The Search for Spock")
VOYAGE_HOME = ("tt0092007", "The Voyage Home")
FINAL_FRONTIER = ("tt0098382", "The Final Frontier")
UNDISCOVERED_COUNTRY = ("tt0102975", "The Undiscovered Country")
SECTION_31 = ("tt9603060", "Section 31")
NEMESIS = ("tt0253754", "Nemesis")

FILMS_RELEASED_DURING_SHARED_YEARS = [
    ("1994-11-18", "tt0111280", "Generations"),
    ("1996-11-22", "tt0117731", "First Contact"),
    ("1998-12-11", "tt0120844", "Insurrection"),
]

SHARED_YEARS_SEASONS = {"TNG": [6, 7], "DS9": [1, 2, 3, 4, 5, 6, 7], "VOY": [1, 2, 3, 4, 5, 6, 7]}


def fetch_series(code):
    request = Request(
        f"https://skyhook.sonarr.tv/v1/tvdb/shows/en/{SERIES[code]}",
        headers={"User-Agent": "kometa-playlist-builder"},
    )
    with urlopen(request, timeout=60) as response:
        return json.load(response)


shows = {code: fetch_series(code) for code in SERIES}


def aired(episode):
    return bool(episode.get("airDate")) and episode["airDate"] <= TODAY


def season_episodes(code, season):
    return sorted(
        (episode for episode in shows[code]["episodes"] if episode["seasonNumber"] == season),
        key=lambda episode: episode["episodeNumber"],
    )


def all_seasons(code):
    return sorted({episode["seasonNumber"] for episode in shows[code]["episodes"] if episode["seasonNumber"] > 0})


def episode_line(code, episode):
    season, number = episode["seasonNumber"], episode["episodeNumber"]
    return f"tvdb_episode:{SERIES[code]}_{season}_{number} # {code} S{season:02}E{number:02} {episode['title']}"


def seasons(code, numbers=None):
    lines = []
    for season in numbers or all_seasons(code):
        episodes = season_episodes(code, season)
        if episodes and all(aired(episode) for episode in episodes):
            lines.append(f"tvdb_season:{SERIES[code]}_{season} # {code} season {season}")
        else:
            lines.extend(episode_line(code, episode) for episode in episodes if aired(episode))
    return lines


def films(*entries):
    return [f"{imdb_id} # {title}" for imdb_id, title in entries]


def find_episode(code, season, title_part):
    matches = [episode for episode in season_episodes(code, season) if title_part in episode["title"]]
    if len(matches) != 1:
        sys.exit(f"Expected one {code} season {season} episode titled '{title_part}', found {len(matches)}")
    return matches[0]


def shared_years_in_broadcast_order():
    show_rank = {code: rank for rank, code in enumerate(SHARED_YEARS_SEASONS)}
    dated = [
        ((episode["airDate"], show_rank[code], episode["seasonNumber"], episode["episodeNumber"]), episode_line(code, episode))
        for code, season_numbers in SHARED_YEARS_SEASONS.items()
        for season in season_numbers
        for episode in season_episodes(code, season)
    ]
    dated += [((released, -1, 0, 0), f"{imdb_id} # {title}") for released, imdb_id, title in FILMS_RELEASED_DURING_SHARED_YEARS]
    ordered = [line for _, line in sorted(dated)]
    the_pegasus = episode_line("TNG", find_episode("TNG", 7, "The Pegasus"))
    ordered.insert(ordered.index(the_pegasus) + 1, episode_line("ENT", ENTERPRISE_FINALE))
    return ordered


THE_CAGE = episode_line("TOS", find_episode("TOS", 0, "The Cage"))
ENTERPRISE_FINALE = find_episode("ENT", 4, "These Are the Voyages")
ENTERPRISE_BEFORE_FINALE = [
    episode_line("ENT", episode) for episode in season_episodes("ENT", 4) if episode is not ENTERPRISE_FINALE
]

lines = [
    *seasons("ENT", [1, 2, 3]),
    *ENTERPRISE_BEFORE_FINALE,
    THE_CAGE,
    *seasons("DIS", [1, 2]),
    *seasons("SNW"),
    *seasons("TOS"),
    *seasons("TAS"),
    *films(TMP, WRATH_OF_KHAN, SEARCH_FOR_SPOCK, VOYAGE_HOME, FINAL_FRONTIER, UNDISCOVERED_COUNTRY),
    *films(SECTION_31),
    *seasons("TNG", [1, 2, 3, 4, 5]),
    *shared_years_in_broadcast_order(),
    *films(NEMESIS),
    *seasons("LD"),
    *seasons("PRO"),
    *seasons("PIC"),
    *seasons("DIS", [3, 4, 5]),
    *seasons("SFA"),
]

OUTPUT.write_text("\n".join(lines) + "\n")
print(f"{len(lines)} lines written to {OUTPUT.name}")
