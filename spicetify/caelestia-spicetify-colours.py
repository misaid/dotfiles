#!/usr/bin/env python3
"""Write the Spicetify caelestia colour file from the current Caelestia scheme.

Reads ~/.local/state/caelestia/scheme.json and writes
~/.config/spicetify/Themes/Ziro/color.ini. Run from the Caelestia
theme.postHook, followed by `spicetify apply`.
"""
import json
import os
import subprocess
import sys

STATE = os.path.expanduser("~/.local/state/caelestia/scheme.json")
OUT = os.path.expanduser("~/.config/spicetify/Themes/Ziro/color.ini")
SPICETIFY = os.path.expanduser("~/.spicetify/spicetify")


def main():
    with open(STATE, encoding="utf-8") as f:
        scheme = json.load(f)
    c = scheme["colours"]

    def pick(*names, default="000000"):
        for n in names:
            if n in c:
                return c[n]
        return default

    # Key roles follow the Ziro theme's documented colour explanation:
    # main/sidebar/player = background, card = tracklists and inputs,
    # shadow = text on buttons, selected rows and tabs, button-active = play
    # button, button-disabled = borders, seekbar and scrollbar.
    rows = {
        "text": pick("onBackground"),
        "subtext": pick("onSurfaceVariant"),
        "sidebar-text": pick("onBackground"),
        "main": pick("surface", "background"),
        "main-elevated": pick("surfaceContainerLow", "surface"),
        "sidebar": pick("surface", "background"),
        "player": pick("surface", "background"),
        "card": pick("surfaceContainer", "surface"),
        "shadow": pick("onPrimary"),
        "selected-row": pick("primary"),
        "button": pick("primary"),
        "button-active": pick("primary"),
        "button-disabled": pick("surfaceContainerHighest", "outlineVariant"),
        "tab-active": pick("primary"),
        "highlight": pick("surfaceContainerHigh", "surfaceContainer"),
        "highlight-elevated": pick("surfaceContainerHighest", "surfaceContainerHigh"),
        "notification": pick("primary"),
        "notification-error": pick("error"),
        "misc": pick("outline"),
    }
    # The section name sets Spotify's light or dark mode, so use the scheme mode.
    mode = "light" if str(scheme.get("mode", "dark")).lower() == "light" else "dark"
    os.makedirs(os.path.dirname(OUT), exist_ok=True)
    tmp = OUT + ".tmp"
    with open(tmp, "w", encoding="utf-8") as f:
        f.write(f"[{mode}]\n" + "".join(f"{k} = {v}\n" for k, v in rows.items()))
    os.replace(tmp, OUT)
    subprocess.run([SPICETIFY, "config", "color_scheme", mode], capture_output=True)
    print(f"wrote {OUT} ({mode})")


if __name__ == "__main__":
    sys.exit(main())
