#!/usr/bin/env bash
set -euo pipefail

# Usage: bash install-profile.sh ./packages/profiles/system.txt

profile=${1:-}

if [[ -z $profile ]]; then
    echo "Usage: ${0##*/} <profile-file>" >&2
    exit 1
fi

if [[ ! -f $profile ]]; then
    echo "Profile '$profile' not found." >&2
    exit 1
fi

# Strip CRs, comments (full-line and inline), surrounding whitespace, blank lines
mapfile -t packages < <(
    tr -d '\r' <"$profile" |
        sed 's/#.*//; s/^[[:space:]]*//; s/[[:space:]]*$//; /^$/d'
)

if ((${#packages[@]} == 0)); then
    echo "No packages listed in '$profile'." >&2
    exit 1
fi

sudo pacman -S --needed "${packages[@]}"
