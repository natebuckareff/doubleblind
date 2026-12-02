#!/usr/bin/env bash
# Regenerates the spoken clips in audio/ with flite.
# Rerun after changing COLORS in app.js. Keys must match CLIP_KEYS there.
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p audio

voice=slt

declare -A phrases=(
  [click-to-start]="Click to start"
  [start]="Start"
  [correct]="Correct"
  [wrong]="Wrong"
  [trial-stopped]="Trial stopped"
  [trial-complete]="Trial complete"
  [out-of]="out of"
  [scroll-to-choose]="Scroll to choose a colour"
  [no-selection]="No colour selected"
  [click-for-new-trial]="Click to start a new trial"
  [red]="Red"
  [orange]="Orange"
  [yellow]="Yellow"
  [green]="Green"
  [blue]="Blue"
  [purple]="Purple"
)
numbers=(zero one two three four five six seven eight nine ten)
for i in "${!numbers[@]}"; do phrases[n$i]="${numbers[$i]}"; done

for key in "${!phrases[@]}"; do
  flite -voice "$voice" -t "${phrases[$key]}" -o "audio/$key.wav"
done
echo "wrote ${#phrases[@]} clips to audio/"
