#!/bin/zsh
#
# release.sh — set the app version, bump the build number, tag and publish a GitHub release.
#
# Usage:
#   scripts/release.sh <version> [notes-file]   e.g. scripts/release.sh 3.0.1 notes.md
#   scripts/release.sh --bump-build             only increase the build number (e.g. for a new TestFlight upload)
#
# Rules this script enforces, so app, Xcode and GitHub always agree:
#   - Versions have three parts: MAJOR.MINOR.PATCH (3.0.0, 3.0.1, 3.1.0 …)
#   - A new version must be higher than the current one (compared part by part, like the App Store does)
#   - The build number (CURRENT_PROJECT_VERSION) only ever goes up by one
#   - The Git tag is exactly "v" + the Xcode version, e.g. v3.0.1
#
# If Xcode already has the requested version (because it was set by hand), the build number is kept.
# Without a notes file, GitHub generates the release notes from the commits since the last release.

set -euo pipefail

cd "${0:A:h}/.."
PBXPROJ="DailyToolbox.xcodeproj/project.pbxproj"

current_version() { grep -m1 'MARKETING_VERSION = ' "$PBXPROJ" | sed -E 's/.*= ([^;]+);/\1/'; }
current_build()   { grep -m1 'CURRENT_PROJECT_VERSION = ' "$PBXPROJ" | sed -E 's/.*= ([^;]+);/\1/'; }

set_version() { sed -i '' -E "s/MARKETING_VERSION = [^;]+;/MARKETING_VERSION = $1;/g" "$PBXPROJ"; }
set_build()   { sed -i '' -E "s/CURRENT_PROJECT_VERSION = [^;]+;/CURRENT_PROJECT_VERSION = $1;/g" "$PBXPROJ"; }

# Returns success if $1 is strictly higher than $2 (MAJOR.MINOR.PATCH, missing parts count as 0).
version_gt() {
    local -a a b
    a=("${(@s:.:)1}") b=("${(@s:.:)2}")
    for i in 1 2 3; do
        local x=${a[i]:-0} y=${b[i]:-0}
        (( x > y )) && return 0
        (( x < y )) && return 1
    done
    return 1
}

fail() { print -u2 "Error: $1"; exit 1; }

require_clean_master() {
    [[ "$(git branch --show-current)" == "master" ]] || fail "not on master"
    [[ -z "$(git status --porcelain)" ]] || fail "working tree has uncommitted changes"
    git fetch -q origin master
    [[ "$(git rev-parse HEAD)" == "$(git rev-parse origin/master)" ]] || fail "master is not in sync with origin/master"
}

if [[ "${1:-}" == "--bump-build" ]]; then
    require_clean_master
    build=$(( $(current_build) + 1 ))
    set_build "$build"
    git commit -q -am "Bump build number to $build"
    git push -q origin master
    print "Build number is now $build (version $(current_version))."
    exit 0
fi

new_version="${1:-}"
notes_file="${2:-}"
[[ "$new_version" =~ '^[0-9]+\.[0-9]+\.[0-9]+$' ]] || fail "usage: scripts/release.sh <MAJOR.MINOR.PATCH> [notes-file]"
[[ -z "$notes_file" || -f "$notes_file" ]] || fail "notes file not found: $notes_file"
tag="v$new_version"
git rev-parse -q --verify "refs/tags/$tag" >/dev/null && fail "tag $tag already exists"
command -v gh >/dev/null || fail "GitHub CLI (gh) is not installed"

require_clean_master

old_version=$(current_version)
build=$(current_build)
if [[ "$old_version" != "$new_version" ]]; then
    version_gt "$new_version" "$old_version" || fail "$new_version is not higher than the current version $old_version"
    build=$(( build + 1 ))
    set_version "$new_version"
    set_build "$build"
    git commit -q -am "Release $new_version (build $build)"
fi

print "Releasing $new_version (build $build) as $tag …"
git tag -a "$tag" -m "DailyToolbox $new_version (build $build)"
git push -q origin master "$tag"

if [[ -n "$notes_file" ]]; then
    gh release create "$tag" --title "DailyToolbox $new_version" --notes-file "$notes_file" --latest
else
    gh release create "$tag" --title "DailyToolbox $new_version" --generate-notes --latest
fi
