#!/usr/bin/env bash
set -euo pipefail
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
mkdir -p build/morphix
target=build/morphix/governance-history.json
rm -f "$target"
base=()
for tag in v1.0.0-rc.4 v1.0.0-rc.5; do
  # Analyze only the tagged sources with today's CLI and the same policy.
  mkdir "$work/$tag"
  git archive "refs/tags/$tag" lib/src/pages lib/src/widgets apps/checkout/lib | tar -x -C "$work/$tag"
  cp tool/governance.yaml "$work/$tag/morphix.yaml"
  dart run morphix ci governance --config "$work/$tag/morphix.yaml" \
    --label "$tag" "${base[@]}" --out "$work/$tag.json"
  base=(--base "$work/$tag.json")
done
jq -se '
  (.[0].modules | sort_by(.path)) as $before |
  (.[1].modules | sort_by(.path)) as $after |
  if length == 2 and ($before | length) == 3 and
     all(.[].modules[]; .files > 0) and
     all(.[].findings[]; .file != "lib/src/widgets/display/ds_card.dart" or
       .replacement != "DsCard") and
     ($after | length) == 3 and all(range(3);
       . as $i | $before[$i] as $a | $after[$i] as $b |
       $a.path == $b.path and $b.delta.usages == $b.usages - $a.usages and
       $b.delta.candidates == $b.candidates - $a.candidates) and
     ([$after[] | select(.path == "apps/checkout/lib")][0] as $checkout |
       $checkout.usages > 0 and $checkout.candidates <
       ([$before[] | select(.path == "apps/checkout/lib")][0].candidates))
  then {schemaVersion:1, reports:.} else error("Invalid RC comparison") end
' "$work/v1.0.0-rc.4.json" "$work/v1.0.0-rc.5.json" > "$work/history.json"
mv "$work/history.json" "$target"
