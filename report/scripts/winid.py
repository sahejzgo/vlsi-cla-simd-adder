"""Print the window ID of the frontmost on-screen window whose owner app
(and optionally title) contains the given text. Used with `screencapture -l`.

Run with the project venv (Homebrew Python blocks pip --user, PEP 668):
    tools/.venv/bin/python tools/winid.py <owner> [title]
    tools/.venv/bin/python tools/winid.py --list      # show all windows
"""
import sys, Quartz

wins = Quartz.CGWindowListCopyWindowInfo(
    Quartz.kCGWindowListOptionOnScreenOnly | Quartz.kCGWindowListExcludeDesktopElements,
    Quartz.kCGNullWindowID)

if sys.argv[1:] == ["--list"]:
    for w in wins:
        print(w["kCGWindowNumber"], w.get("kCGWindowLayer"),
              repr(w.get("kCGWindowOwnerName")), repr(w.get("kCGWindowName")))
    sys.exit()

owner = sys.argv[1].lower()
title = sys.argv[2].lower() if len(sys.argv) > 2 else ""
for w in wins:  # ordered front to back
    o = str(w.get("kCGWindowOwnerName", "")).lower()
    t = str(w.get("kCGWindowName", "") or "").lower()
    if owner in o and title in t and w.get("kCGWindowLayer", 1) == 0:
        print(w["kCGWindowNumber"]); break
else:
    sys.exit("no matching window")
