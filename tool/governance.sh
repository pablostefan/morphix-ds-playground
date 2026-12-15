#!/usr/bin/env bash
set -euo pipefail
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
mkdir -p build/morphix
target=build/morphix/governance-history.json
rm -f "$target"
base=()
for tag in v1.0.0-rc.2 v1.0.0-rc.3; do
  # Analyze only the tagged sources with today's CLI and the same policy.
  mkdir "$work/$tag"
  git archive "refs/tags/$tag" lib/src/pages lib/src/widgets | tar -x -C "$work/$tag"
  cp tool/governance.yaml "$work/$tag/morphix.yaml"
  dart run morphix ci governance --config "$work/$tag/morphix.yaml" \
    --label "$tag" "${base[@]}" --out "$work/$tag.json"
  base=(--base "$work/$tag.json")
done
jq -se '
  (.[0].modules | sort_by(.path)) as $before |
  (.[1].modules | sort_by(.path)) as $after |
  if length == 2 and ($before | length) == 2 and
     all(.[].modules[]; .files > 0) and
     all(.[].findings[]; .file != "lib/src/widgets/display/ds_card.dart" or
       .replacement != "DsCard") and
     ($after | length) == 2 and all(range(2);
       . as $i | $before[$i] as $a | $after[$i] as $b |
       $a.path == $b.path and $b.delta.usages == $b.usages - $a.usages and
       $b.delta.candidates == $b.candidates - $a.candidates)
  then {schemaVersion:1, reports:.} else error("Invalid RC comparison") end
' "$work/v1.0.0-rc.2.json" "$work/v1.0.0-rc.3.json" > "$work/history.json"
mv "$work/history.json" "$target"
