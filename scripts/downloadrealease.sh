#/usr/bin/env bash
# ref https://stackoverflow.com/questions/66946475/how-to-download-all-files-from-github-release
set -e

UR="armstjc"
REPO="milb-data-repository"

REPO_URL="https://api.github.com/repos/armstjc/milb-data-repository/releases/tags/season_player_batting"

RESPONSE_LIST=$(curl -L -H "Accept: application/vnd.github+json" -H "X-GitHub-Api-Version: 2026-03-10" $REPO_URL)



 for f in $(echo "$RESPONSE_LIST" | grep browser_download | cut -d\" -f4); do wget -P ./data/raw/milb_batting_stats/ "$f" ; done;
