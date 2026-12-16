#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
README_PATH="$ROOT_DIR/README.md"
GITHUB_USER="bubbleptr"
REPOS=(
  domo pinomad awesome-pi vpsgogo aoa dureview pace
  Voily VibeBar concerto MindBack LawTriage gtrboard ZenBlog
)

start_line="$(awk '/^<!-- TECH_STACK_START -->$/ { print NR }' "$README_PATH")"
end_line="$(awk '/^<!-- TECH_STACK_END -->$/ { print NR }' "$README_PATH")"
if [[ ! "$start_line" =~ ^[0-9]+$ || ! "$end_line" =~ ^[0-9]+$ ]] || (( start_line >= end_line )); then
  echo "Expected one ordered pair of TECH_STACK markers in README.md." >&2
  exit 1
fi

# Fetch visibility and Linguist bytes together. Stop if a project went private.
projects=()
for repo in "${REPOS[@]}"; do
  project="$(gh repo view "$GITHUB_USER/$repo" --json name,visibility,languages)"
  if ! jq -e '.visibility == "PUBLIC"' <<<"$project" >/dev/null; then
    echo "Could not verify public visibility for $GITHUB_USER/$repo." >&2
    exit 1
  fi
  projects+=("$project")
done

# Calculate shares against every byte before applying the display threshold.
rows="$(printf '%s\n' "${projects[@]}" | jq -sr '
  [ .[] as $project | $project.languages[]
    | {lang: .node.name, repo: $project.name, bytes: .size} ]
  | (map(.bytes) | add) as $total
  | if ($total // 0) <= 0 then error("No language bytes found") else . end
  | group_by(.lang)
  | map({
      lang: .[0].lang,
      share: ((map(.bytes) | add) * 100 / $total),
      repos: (sort_by(-.bytes) | .[:4] | map(.repo) | join(", "))
    })
  | sort_by(-.share)[] | select(.share >= 1)
  | [.lang, .share, .repos] | @tsv
')"

updated_file="$(mktemp "$ROOT_DIR/.README.md.XXXXXX")"
trap 'rm -f -- "$updated_file"' EXIT
cp -p "$README_PATH" "$updated_file"
{
  head -n "$start_line" "$README_PATH"
  echo "_GitHub Linguist · ${#REPOS[@]} public repositories · $(date -u '+%Y-%m-%d') · languages ≥1% by bytes._"
  echo
  echo "| Language | Share | Top repos |"
  echo "| --- | ---: | --- |"
  LC_ALL=C awk -F '\t' '{ printf "| %s | %.1f%% | %s |\n", $1, $2, $3 }' <<<"$rows"
  tail -n +"$end_line" "$README_PATH"
} > "$updated_file"

mv "$updated_file" "$README_PATH"
echo "Tech stack section refreshed in $README_PATH"
