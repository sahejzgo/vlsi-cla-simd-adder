#!/bin/bash
# layouts/shot.sh <dir with .mag> <cell name> <output png> [window WxH] [x1 y1 x2 y2 (zoom box, λ)]
# Opens the cell in the MAGIC GUI (course tech loaded explicitly), zooms to fit, captures the
# layout window with screencapture, then closes MAGIC.
DIR="$1"; CELL="$2"; OUTPNG="$3"; GEO="${4:-1000x1100}"
ZOOM=""
if [ -n "$8" ]; then ZOOM="box $5 $6 $7 $8; findbox zoom"; fi
ROOT="$(cd "$(dirname "$0")/.." && pwd)"   # project root, relative to this script
RC="$DIR/.shot_$CELL.tcl"
cat > "$RC" <<TCL
tech load "$ROOT/models/SCN6M_DEEP.09.tech27"
after 1500 {
  catch {wm geometry .layout1 ${GEO}+40+40}
  load $CELL
  select top cell
  ${EXPAND:+expand}
  view
  $ZOOM
  select clear
}
TCL
cd "$DIR"
TK_LIBRARY=/opt/local/lib/tk8-x11/tk8.6 /opt/local/bin/magic -rcfile "$RC" </dev/null >/dev/null 2>&1 &
PID=$!
for i in $(seq 1 30); do sleep 1; "$ROOT/tools/.venv/bin/python" "$ROOT/tools/winid.py" xquartz layout1 >/dev/null 2>&1 && break; done
sleep 5
OK=0
for t in 1 2 3; do
  ID=$("$ROOT/tools/.venv/bin/python" "$ROOT/tools/winid.py" xquartz layout1)
  if screencapture -o -l "$ID" "$OUTPNG" 2>/dev/null && [ -s "$OUTPNG" ]; then OK=1; break; fi
  sleep 2
done
pkill -f "\.shot_$CELL\.tcl" 2>/dev/null
kill $PID 2>/dev/null
sleep 1
rm -f "$RC"
[ $OK = 1 ] && echo "captured $OUTPNG" || echo "FAILED $OUTPNG"
