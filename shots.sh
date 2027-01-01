#!/bin/sh
# Contact sheet of the film. Usage: shots.sh <out dir> <wide|tall> <p> [p...]
here=$(cd "$(dirname "$0")" && pwd -W 2>/dev/null || pwd)
out=$1; kind=$2; shift 2
mkdir -p "$out"
if [ "$kind" = tall ]; then w=390; h=780; cols=4; else w=1280; h=720; cols=2; fi
sheet="$out/$kind.html"
echo "<body style='margin:0;display:grid;grid-template-columns:repeat($cols,${w}px);gap:8px;background:#fff'>" > "$sheet"
n=0
for p in "$@"; do echo "<iframe src='file:///$here/source.html?p=$p&t=1.3' style='border:0;width:${w}px;height:${h}px'></iframe>" >> "$sheet"; n=$((n+1)); done
rows=$(( (n + cols - 1) / cols ))
"/c/Program Files/Google/Chrome/Application/chrome.exe" --headless=new --hide-scrollbars --allow-file-access-from-files --virtual-time-budget=5000 \
  --window-size=$((cols*w+(cols-1)*8)),$((rows*(h+8))) --force-device-scale-factor=${SCALE:-0.75} --screenshot="$(cygpath -w "$out/$kind.png")" "file:///$(cygpath -m "$sheet")" 2>/dev/null
ls -la "$out/$kind.png"
