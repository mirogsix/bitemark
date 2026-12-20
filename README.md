# BiteMark

**A $0, single-file macOS menu bar traffic light that stops AI coding chats from snowballing and trims visual token bloat.**

Built for **Cursor**, **Claude Code**, **Windsurf**, and any tool supporting `AGENTS.md`. No accounts, no proxies, no API keys, and zero macOS privacy permission pop-ups.

## Status Lights (via SwiftBar)

| Light | State | Threshold |
| :--- | :--- | :--- |
| Gray Ring | **Paused / Off** | Marker rules cleanly removed |
| Green | **Fresh** | Under 15m and under 8 edited files |
| Amber | **Getting Heavy** | 15-34m or 8-19 edits (good time to `savepoint`) |
| Red | **Snowball Zone** | 35m+ or 20+ edits (checkpoint and open a New Chat) |

With one click, BiteMark injects or removes a 12-line `savepoint` rule wrapped in `<!-- BITEMARK:START -->` / `<!-- BITEMARK:END -->` markers without touching your existing rules.

## Visual & Photo Handling (100% Local)

* **Text-Only Distillation:** Typing `savepoint` tells your AI to summarize pasted screenshots into 2-3 short spec bullets (colors, layout, alignment bugs) plus local path pointers inside `SAVEPOINT.md` — dropping heavy image payloads when you open a New Chat.
* **Visual Bloat Alert:** Flags stray screenshots (`Screenshot*.png`, `Screen Shot*.png`, `CleanShot*.png`, `SCR-*.png`) and oversized SVGs (`over 50KB`) outside `public/`, `assets/`, and `static/`.
* **Built-In `sips` Image Shrinker:** Resizes any picked screenshot to 1024px on the long edge and copies it straight to your clipboard with zero extra installs.
* **Hands Off Your Assets:** Never modifies `public/`, `assets/`, or `static/`, and never snoops on `~/Desktop` or `~/Downloads`.

## Install (macOS 12+)

1. Install free, open-source [SwiftBar](https://github.com/swiftbar/SwiftBar/releases):

       brew install --cask swiftbar

2. Add `bitemark.30s.sh` to your SwiftBar plugins folder:
   * **One-click import:** `swiftbar://addplugin?src=https://raw.githubusercontent.com/mirogsix/bitemark/main/bitemark.30s.sh`
   * **Manual:** Download `bitemark.30s.sh`, move it into your SwiftBar plugin folder, and run `chmod +x bitemark.30s.sh`.

## Daily Workflow

1. Click BiteMark in your menu bar -> **Enable BiteMark Rule** -> pick your project folder.
2. Pick your **Target Tool** (`Cursor`, `Claude Code`, `Windsurf`, or `Universal AGENTS.md`).
3. When the dot turns Amber or Red, click **Copy "savepoint" Prompt & Reset Timer** and paste into chat.
4. Open a **New Chat** and paste `load savepoint`.
5. Click **Disable BiteMark Rule** anytime to strip BiteMark's markers cleanly.

## Privacy

Zero network calls, zero telemetry, zero API keys, Bash 3.2-compatible, sub-100ms pruned scans. All state lives in SwiftBar's cache directory (`~/.cache/bitemark` fallback).

## License

MIT © 2026 [mirogsix](https://github.com/mirogsix)
