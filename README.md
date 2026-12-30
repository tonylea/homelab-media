# homelab-media

The homelab's media apps: finding, downloading, organising and playing films, TV, music, books and comics.

## Apps

| App | What it does | Chart |
| --- | --- | --- |
| audiobookshelf | audiobookshelf, serving audiobooks and podcasts from the Kingston SSD over NFS | [helm-chart-audiobookshelf](https://github.com/tonylea/helm-chart-audiobookshelf) |
| bazarr | Bazarr, fetching subtitles for Sonarr's TV shows and Radarr's movies | [helm-chart-bazarr](https://github.com/tonylea/helm-chart-bazarr) |
| bookshelf | Bookshelf, finding books and audiobooks and importing them into the libraries on the Kingston | [helm-chart-bookshelf](https://github.com/tonylea/helm-chart-bookshelf) |
| calibre-web-automated | Calibre-Web-Automated, with its databases on Longhorn and its books on the Kingston SSD over NFS | [helm-chart-calibre-web-automated](https://github.com/tonylea/helm-chart-calibre-web-automated) |
| drive-keepalive | Keeps the Mac mini's hard drives spinning while the k3s Plex is most used, since they stop seconds after each access | Own templates |
| flaresolverr | FlareSolverr, getting Prowlarr's requests to Cloudflare-protected indexers past their challenges | [helm-chart-flaresolverr](https://github.com/tonylea/helm-chart-flaresolverr) |
| kometa | Kometa, managing Plex's collections, overlays, playlists and metadata | [helm-chart-kometa](https://github.com/tonylea/helm-chart-kometa) |
| komga | Komga, serving the comics on the 2025 Mac mini's Sabrent, Samsung T5 and Samsung T7 drives | [helm-chart-komga](https://github.com/tonylea/helm-chart-komga) |
| lidarr | Lidarr, finding music and importing it into the library on the Crucial | [helm-chart-lidarr](https://github.com/tonylea/helm-chart-lidarr) |
| mylar3 | Mylar3, finding comics and importing them into one drive's library; an instance per drive, since Mylar3 takes one comic location | [helm-chart-mylar3](https://github.com/tonylea/helm-chart-mylar3) |
| nzbhydra2 | NZBHydra2, holding the Usenet indexers and serving them to Prowlarr as one | [helm-chart-nzbhydra2](https://github.com/tonylea/helm-chart-nzbhydra2) |
| plex | Plex Media Server in k3s, alongside the one on the 2025 Mac mini's macOS | [helm-chart-plex](https://github.com/tonylea/helm-chart-plex) |
| prowlarr | Prowlarr, holding the torrent indexers and NZBHydra2, and syncing them to the *arr apps | [helm-chart-prowlarr](https://github.com/tonylea/helm-chart-prowlarr) |
| radarr | Radarr, finding movies and importing them into the library on Media-2 | [helm-chart-radarr](https://github.com/tonylea/helm-chart-radarr) |
| recyclarr | Recyclarr, syncing TRaSH Guides' quality profiles, custom formats and naming to Sonarr and Radarr | [helm-chart-recyclarr](https://github.com/tonylea/helm-chart-recyclarr) |
| romm | RomM, serving the game library from the Crucial SSD over NFS, with its database on the shared MariaDB server | [helm-chart-romm](https://github.com/tonylea/helm-chart-romm) |
| sabnzbd | SABnzbd, downloading and unpacking Usenet jobs for the *arr apps | [helm-chart-sabnzbd](https://github.com/tonylea/helm-chart-sabnzbd) |
| seerr | Seerr, taking requests for films and series, with its database on its own Postgres | [seerr](https://github.com/seerr-team/seerr) |
| sonarr | Sonarr, finding TV shows and importing them into the library on Media-1 | [helm-chart-sonarr](https://github.com/tonylea/helm-chart-sonarr) |
| tautulli | Tautulli, keeping the history and statistics of what's played on each Plex | [helm-chart-tautulli](https://github.com/tonylea/helm-chart-tautulli) |
| tdarr | The Tdarr server, queueing transcodes and health checks of the TV and movie libraries | [helm-chart-tdarr](https://github.com/tonylea/helm-chart-tdarr) |
| transmission | Transmission, downloading torrents for the *arr apps, with all its traffic through a VPN tunnel | [helm-chart-transmission](https://github.com/tonylea/helm-chart-transmission) |
| tubearchivist | Tube Archivist, archiving YouTube channels and playlists to Media-2 | [helm-chart-tubearchivist](https://github.com/tonylea/helm-chart-tubearchivist) |
| unpackerr | Unpackerr, extracting finished torrent downloads for the *arr apps to import | [helm-chart-unpackerr](https://github.com/tonylea/helm-chart-unpackerr) |
| whisparr | Whisparr, finding videos and importing them into the library on Media-2 | Own templates |
