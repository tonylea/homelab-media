#!/usr/bin/env python3
"""Rewrite Kometa's One Chicago playlist from TVmaze, in broadcast order."""

import json
from pathlib import Path
from urllib.request import urlopen

OUTPUT = Path(__file__).resolve().parent.parent / "helm/kometa/files/one-chicago.txt"

SHOWS = {
    59: None,  # Chicago Fire
    56: None,  # Chicago P.D.
    2246: None,  # Chicago Med
    12327: None,  # Chicago Justice
    103: {(15, 15), (16, 7), (16, 20), (17, 14)},  # Law & Order: SVU crossovers
    32158: {(2, 19)},  # FBI crossover
}

episodes = []
for show_id, wanted in SHOWS.items():
    with urlopen(f"https://api.tvmaze.com/shows/{show_id}?embed=episodes", timeout=30) as response:
        show = json.load(response)
    for episode in show["_embedded"]["episodes"]:
        number = (episode["season"], episode["number"])
        if episode["airstamp"] and (wanted is None or number in wanted):
            episodes.append((episode["airstamp"], show["externals"]["thetvdb"], *number, show["name"]))

lines = ["# Written by scripts/update-one-chicago-playlist.py"]
for _, tvdb_id, season, number, name in sorted(episodes):
    lines.append(f"tvdb_episode:{tvdb_id}_{season}_{number} # {name} S{season:02}E{number:02}")

OUTPUT.write_text("\n".join(lines) + "\n")
print(f"{len(episodes)} episodes written to {OUTPUT.name}")
