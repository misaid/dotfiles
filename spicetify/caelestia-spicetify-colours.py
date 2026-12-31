#!/usr/bin/env python3
"""Write the Spicetify caelestia colour file from the current Caelestia scheme.

Reads ~/.local/state/caelestia/scheme.json and writes
~/.config/spicetify/Themes/caelestia/color.ini. Run from the Caelestia
theme.postHook, followed by `spicetify apply`.
"""
import json
import os
import sys

STATE = os.path.expanduser("~/.local/state/caelestia/scheme.json")
OUT = os.path.expanduser("~/.config/spicetify/Themes/caelestia/color.ini")


def main():
    with open(STATE, encoding="utf-8") as f:
        c = json.load(f)["colours"]

    def pick(*names, default="000000"):
        for n in names:
            if n in c:
                return c[n]
        return default

    rows = {
        "text": pick("onBackground"),
        "subtext": pick("onSurfaceVariant"),
        "sidebar-text": pick("onBackground"),
        "main": pick("background"),
        "main-elevated": pick("surfaceContainer", "surface"),
        "highlight": pick("surfaceContainerHigh", "surface"),
        "highlight-elevated": pick("surfaceContainerHighest", "surface"),
        "sidebar": pick("background"),
        "player": pick("background"),
        "card": pick("surface"),
        "shadow": "000000",
        "selected-row": pick("primary"),
        "button": pick("primary"),
        "button-active": pick("primary"),
        "button-disabled": pick("outline"),
        "button-secondary": pick("secondary"),
        "button-secondary-active": pick("secondary"),
        "tab-active": pick("primaryContainer"),
        "notification": pick("primary"),
        "notification-error": pick("error"),
        "misc": pick("outline"),
    }
    os.makedirs(os.path.dirname(OUT), exist_ok=True)
    tmp = OUT + ".tmp"
    with open(tmp, "w", encoding="utf-8") as f:
        f.write("[caelestia]\n" + "".join(f"{k} = {v}\n" for k, v in rows.items()))
    os.replace(tmp, OUT)
    print(f"wrote {OUT}")


if __name__ == "__main__":
    sys.exit(main())
