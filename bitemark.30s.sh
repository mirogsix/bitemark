#!/bin/bash
# <xbar.title>BiteMark</xbar.title>
# <xbar.version>v1.0.0</xbar.version>
# <xbar.author>mirogsix</xbar.author>
# <xbar.author.github>mirogsix</xbar.author.github>
# <xbar.desc>Dynamic menu bar status light and clean 12-line savepoint rule toggle to stop AI chat snowballing and visual token bloat.</xbar.desc>
# <xbar.dependencies>bash</xbar.dependencies>
# <xbar.abouturl>https://github.com/mirogsix/bitemark</xbar.abouturl>
# <swiftbar.hideAbout>false</swiftbar.hideAbout>
# <swiftbar.hideRunInTerminal>true</swiftbar.hideRunInTerminal>
# <swiftbar.hideLastUpdated>false</swiftbar.hideLastUpdated>
# <swiftbar.hideDisablePlugin>false</swiftbar.hideDisablePlugin>
# <swiftbar.hideSwiftBar>false</swiftbar.hideSwiftBar>
# <swiftbar.refreshOnOpen>true</swiftbar.refreshOnOpen>

# BiteMark — $0, local-first, Bash 3.2-compatible SwiftBar plugin
# License: MIT | Copyright (c) 2026 mirogsix (mirogsix@gmail.com)
# Privacy: Zero network calls, zero telemetry, zero API keys, zero Desktop/Downloads snooping.

# ---------------------------------------------------------------------------
# Configuration
# ---------------------------------------------------------------------------

# SF Symbol dot colors (macOS Light & Dark mode friendly hex values)
COLOR_OFF="#8E8E93"    # Gray hollow ring — disabled / paused
COLOR_FRESH="#34C759"  # Green — clean session
COLOR_AMBER="#FF9F0A"  # Amber — good time to savepoint
COLOR_RED="#FF1F1F"    # Bright Red — snowball zone, reset soon

# Thresholds for dynamic light transitions
AMBER_MINUTES=15
RED_MINUTES=35
AMBER_EDITS=8
RED_EDITS=20

# Rule injection boundary markers (only text inside these is ever modified)
MARKER_START="<!-- BITEMARK:START -->"
MARKER_END="<!-- BITEMARK:END -->"

# Optional baked 36x36px @ 144 DPI monochrome templateImage PNG (Base64).
# Auto-populated via: Icon Settings -> Bake Icon into Script (for GitHub)
BAKED_ICON_B64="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"

# Resolve canonical script path (safe for spaces in folder names)
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SCRIPT_PATH="${SCRIPT_DIR}/$(basename "$0")"

# Local state cache (keeps project repositories completely clean)
CACHE_DIR="${SWIFTBAR_PLUGIN_CACHE_PATH:-$HOME/.cache/bitemark}"
mkdir -p "$CACHE_DIR" 2>/dev/null || true

STATE_PROJECT="${CACHE_DIR}/project_dir"
STATE_ENABLED="${CACHE_DIR}/enabled"
STATE_TOOL="${CACHE_DIR}/tool"
STATE_START_TS="${CACHE_DIR}/start_ts"
STATE_MARKER="${CACHE_DIR}/since_marker"
STATE_ICON_B64="${CACHE_DIR}/icon_b64"
STATE_ICON_DISABLED="${CACHE_DIR}/icon_disabled"
ICON_ERROR_LOG="${CACHE_DIR}/icon_error.log"

# ---------------------------------------------------------------------------
# State Helpers (no `source`, safe against special chars in folder names)
# ---------------------------------------------------------------------------

read_state() {
  local file="$1"
  local fallback="$2"
  if [ -f "$file" ]; then
    cat "$file"
  else
    printf '%s' "$fallback"
  fi
}

write_state() {
  local file="$1"
  local value="$2"
  printf '%s' "$value" > "$file"
}

notify() {
  local title="$1"
  local message="$2"
  BM_TITLE="$title" BM_MSG="$message" /usr/bin/osascript -e 'on run' -e 'display notification (system attribute "BM_MSG") with title (system attribute "BM_TITLE")' -e 'end run' >/dev/null 2>&1 || true
}

reset_timer_state() {
  local now
  now="$(date +%s)"
  write_state "$STATE_START_TS" "$now"
  touch "$STATE_MARKER" 2>/dev/null || true
}

# ---------------------------------------------------------------------------
# Target Tool & Rule Injection Helpers
# ---------------------------------------------------------------------------

rule_file_for_tool() {
  local project="$1"
  local tool="$2"
  case "$tool" in
    cursor)   printf '%s' "${project}/.cursor/rules/bitemark.mdc" ;;
    claude)   printf '%s' "${project}/CLAUDE.md" ;;
    windsurf) printf '%s' "${project}/.windsurfrules" ;;
    *)        printf '%s' "${project}/AGENTS.md" ;;
  esac
}

tool_label() {
  case "$1" in
    cursor)   printf '%s' "Cursor (.cursor/rules/bitemark.mdc)" ;;
    claude)   printf '%s' "Claude Code (CLAUDE.md)" ;;
    windsurf) printf '%s' "Windsurf (.windsurfrules)" ;;
    *)        printf '%s' "Universal (AGENTS.md)" ;;
  esac
}

print_rule_block() {
  cat <<'EOF'
<!-- BITEMARK:START -->
## BiteMark Save Point Protocol
When the user types `savepoint`:
1. Stop coding and overwrite `SAVEPOINT.md` (max ~150 tokens) with:
   - **Goal:** 1 sentence describing what we are building.
   - **Active Files & Decisions:** Short bullets of touched files and key choices.
   - **Visual Specs & Refs:** Distill pasted screenshots into 2-3 brief bullet specs (colors, layout, alignment bugs) plus local path pointers only. Never embed images or base64.
   - **Dead Ends Tried:** Brief bullets so the next chat won't repeat failed fixes.
   - **Exact Next Step:** 1 concrete sentence.
2. Reply ONLY with: `Saved to SAVEPOINT.md — open a New Chat and paste: load savepoint`
When the user types `load savepoint`, read `SAVEPOINT.md` silently and execute the Exact Next Step immediately.
<!-- BITEMARK:END -->
EOF
}

remove_rule_from_file() {
  local target="$1"
  local tool="$2"
  [ -f "$target" ] || return 0

  # Strip only lines between BITEMARK:START and BITEMARK:END
  local tmp_file
  tmp_file="$(mktemp "${CACHE_DIR}/strip.XXXXXX")" || return 1
  awk -v s="$MARKER_START" -v e="$MARKER_END" '
    index($0, s) > 0 { skip = 1; next }
    index($0, e) > 0 { skip = 0; next }
    !skip { print }
  ' "$target" > "$tmp_file"

  if [ "$tool" = "cursor" ]; then
    # Delete dedicated .mdc file if only frontmatter/whitespace remains
    local leftover
    leftover="$(awk '
      BEGIN { fm = 0; n = 0 }
      /^---[[:space:]]*$/ { fm++; next }
      fm == 1 && /^(description|alwaysApply|globs):/ { next }
      /[[:graph:]]/ { n++ }
      END { print n }
    ' "$tmp_file")"
    if [ "$leftover" -eq 0 ] 2>/dev/null; then
      rm -f "$target" "$tmp_file"
      rmdir "$(dirname "$target")" 2>/dev/null || true
      return 0
    fi
  fi

  # If a shared file is now completely blank, remove it cleanly; otherwise preserve user content
  if ! grep -q '[[:graph:]]' "$tmp_file" 2>/dev/null; then
    rm -f "$target" "$tmp_file"
  else
    mv "$tmp_file" "$target"
  fi
}

inject_rule_into_file() {
  local target="$1"
  local tool="$2"
  mkdir -p "$(dirname "$target")" || return 1

  # Remove any previous BiteMark block first so injection is idempotent
  remove_rule_from_file "$target" "$tool"

  if [ "$tool" = "cursor" ] && [ ! -f "$target" ]; then
    cat <<'EOF' > "$target"
---
description: BiteMark savepoint checkpoint protocol
alwaysApply: true
---
EOF
  elif [ -f "$target" ]; then
    # Ensure a blank line separator before appending
    printf '\n' >> "$target"
  fi

  print_rule_block >> "$target"
}

pick_project_folder() {
  local chosen
  chosen="$(/usr/bin/osascript -e 'POSIX path of (choose folder with prompt "Select your project folder for BiteMark:")' 2>/dev/null)" || return 1
  # Strip single trailing slash unless root
  if [ "$chosen" != "/" ]; then
    chosen="${chosen%/}"
  fi
  [ -d "$chosen" ] || return 1
  printf '%s' "$chosen"
}

# ---------------------------------------------------------------------------
# Icon Conversion (PNG -> 36x36px @ 144 DPI monochrome templateImage, zero deps)
# ---------------------------------------------------------------------------

convert_png_to_template_b64() {
  local src_png="$1"
  local tmp_dir
  tmp_dir="$(mktemp -d "${CACHE_DIR}/icon.XXXXXX")" || return 1
  local small_png="${tmp_dir}/small.png"
  local out_png="${tmp_dir}/out.png"

  # Fast C resize via built-in macOS sips keeps pixel processing instant
  if ! /usr/bin/sips -Z 128 -s format png "$src_png" --out "$small_png" > /dev/null 2>>"$ICON_ERROR_LOG"; then
    rm -rf "$tmp_dir"
    return 1
  fi

  # AppKit JXA converter: strips white background, crops tightly, outputs 36x36px @ 144 DPI (18x18pt)
  if ! /usr/bin/osascript -l JavaScript - "$small_png" "$out_png" >>"$ICON_ERROR_LOG" 2>&1 <<'JXA_EOF'
ObjC.import('AppKit');
ObjC.import('Foundation');

function run(argv) {
  var srcPath = argv[0];
  var dstPath = argv[1];

  var data = $.NSData.dataWithContentsOfFile(srcPath);
  if (!data || data.isNil()) throw new Error("Failed to read resized PNG: " + srcPath);

  var srcImg = $.NSImage.alloc.initWithData(data);
  if (!srcImg || srcImg.isNil()) throw new Error("Failed to decode NSImage.");

  var sz = srcImg.size;
  var w = Math.max(1, Math.round(sz.width));
  var h = Math.max(1, Math.round(sz.height));

  // Normalize onto an 8-bit RGBA calibrated bitmap
  var srcRep = $.NSBitmapImageRep.alloc.initWithBitmapDataPlanesPixelsWidePixelsHighBitsPerSampleSamplesPerPixelHasAlphaIsPlanarColorSpaceNameBytesPerRowBitsPerPixel(
    $(), w, h, 8, 4, true, false, $.NSCalibratedRGBColorSpace, 0, 0
  );
  $.NSGraphicsContext.saveGraphicsState;
  var ctxIn = $.NSGraphicsContext.graphicsContextWithBitmapImageRep(srcRep);
  $.NSGraphicsContext.setCurrentContext(ctxIn);
  $.NSColor.clearColor.set;
  $.NSRectFill($.NSMakeRect(0, 0, w, h));
  srcImg.drawInRectFromRectOperationFraction($.NSMakeRect(0, 0, w, h), $.NSZeroRect, $.NSCompositingOperationSourceOver, 1.0);
  ctxIn.flushGraphics;
  $.NSGraphicsContext.restoreGraphicsState;

  // Detect whether the image already contains meaningful transparency
  var hasTransparency = false;
  for (var ty = 0; ty < h && !hasTransparency; ty++) {
    for (var tx = 0; tx < w; tx++) {
      var tc = srcRep.colorAtXY(tx, ty);
      if (tc && tc.alphaComponent < 0.90) {
        hasTransparency = true;
        break;
      }
    }
  }

  // Convert to pure black + smooth alpha mask and locate tight bounding box
  var workRep = $.NSBitmapImageRep.alloc.initWithBitmapDataPlanesPixelsWidePixelsHighBitsPerSampleSamplesPerPixelHasAlphaIsPlanarColorSpaceNameBytesPerRowBitsPerPixel(
    $(), w, h, 8, 4, true, false, $.NSCalibratedRGBColorSpace, 0, 0
  );

  var minX = w, minY = h, maxX = -1, maxY = -1;
  for (var y = 0; y < h; y++) {
    for (var x = 0; x < w; x++) {
      var c = srcRep.colorAtXY(x, y).colorUsingColorSpaceName($.NSCalibratedRGBColorSpace);
      if (!c || c.isNil()) continue;
      var a = c.alphaComponent;
      var outA = 0.0;

      if (hasTransparency) {
        outA = a;
      } else {
        var lum = 0.299 * c.redComponent + 0.587 * c.greenComponent + 0.114 * c.blueComponent;
        if (lum >= 0.92) {
          outA = 0.0;
        } else if (lum <= 0.15) {
          outA = 1.0;
        } else {
          outA = (0.92 - lum) / (0.92 - 0.15);
        }
      }

      if (outA > 0.03) {
        if (x < minX) minX = x;
        if (y < minY) minY = y;
        if (x > maxX) maxX = x;
        if (y > maxY) maxY = y;
      }
      workRep.setColorAtXY($.NSColor.colorWithCalibratedRedGreenBlueAlpha(0.0, 0.0, 0.0, outA), x, y);
    }
  }

  if (maxX < minX || maxY < minY) {
    throw new Error("No visible dark icon shape detected in PNG.");
  }

  var cropW = (maxX - minX) + 1;
  var cropH = (maxY - minY) + 1;

  // Render centered inside 36x36px with 2px padding at 18x18pt (144 DPI Retina)
  var targetPx = 36;
  var padPx = 2;
  var availPx = targetPx - (padPx * 2);
  var scale = Math.min(availPx / cropW, availPx / cropH);
  var drawW = cropW * scale;
  var drawH = cropH * scale;
  var drawX = (targetPx - drawW) / 2.0;
  var drawY = (targetPx - drawH) / 2.0;

  var workImg = $.NSImage.alloc.initWithSize($.NSMakeSize(w, h));
  workImg.addRepresentation(workRep);

  var outRep = $.NSBitmapImageRep.alloc.initWithBitmapDataPlanesPixelsWidePixelsHighBitsPerSampleSamplesPerPixelHasAlphaIsPlanarColorSpaceNameBytesPerRowBitsPerPixel(
    $(), targetPx, targetPx, 8, 4, true, false, $.NSCalibratedRGBColorSpace, 0, 0
  );
  $.NSGraphicsContext.saveGraphicsState;
  var ctxOut = $.NSGraphicsContext.graphicsContextWithBitmapImageRep(outRep);
  ctxOut.imageInterpolation = $.NSImageInterpolationHigh;
  $.NSGraphicsContext.setCurrentContext(ctxOut);
  $.NSColor.clearColor.set;
  $.NSRectFill($.NSMakeRect(0, 0, targetPx, targetPx));

  // Flip cropY from top-left pixel space to bottom-left NSImage coordinate space
  var cropRect = $.NSMakeRect(minX, h - 1 - maxY, cropW, cropH);
  var destRect = $.NSMakeRect(drawX, drawY, drawW, drawH);
  workImg.drawInRectFromRectOperationFraction(destRect, cropRect, $.NSCompositingOperationSourceOver, 1.0);
  ctxOut.flushGraphics;
  $.NSGraphicsContext.restoreGraphicsState;

  outRep.setSize($.NSMakeSize(18, 18));

  var pngData = outRep.representationUsingTypeProperties($.NSBitmapImageFileTypePNG, $());
  if (!pngData || pngData.isNil()) throw new Error("Failed to encode output PNG.");

  if (!pngData.writeToFileAtomically(dstPath, true)) {
    throw new Error("Failed to write output PNG to: " + dstPath);
  }
}
JXA_EOF
  then
    rm -rf "$tmp_dir"
    return 1
  fi

  if [ ! -s "$out_png" ]; then
    echo "Converted PNG was empty." >>"$ICON_ERROR_LOG"
    rm -rf "$tmp_dir"
    return 1
  fi

  local b64
  b64="$(base64 < "$out_png" | tr -d '\n\r ')"
  rm -rf "$tmp_dir"
  printf '%s' "$b64"
}

# ---------------------------------------------------------------------------
# Built-in sips Screenshot Shrinker (1024px long edge -> Clipboard)
# ---------------------------------------------------------------------------

shrink_image_to_clipboard() {
  local src
  src="$(/usr/bin/osascript -e 'POSIX path of (choose file of type {"public.image"} with prompt "Pick an image/screenshot to shrink to 1024px and copy:")' 2>/dev/null)" || return 0
  [ -f "$src" ] || return 0

  local tmp_dir
  tmp_dir="$(mktemp -d "${CACHE_DIR}/sips.XXXXXX")" || return 1
  local out_png="${tmp_dir}/shrunk.png"

  local orig_w orig_h new_w new_h
  orig_w="$(/usr/bin/sips -g pixelWidth "$src" 2>/dev/null | awk '/pixelWidth/ {print $2}')"
  orig_h="$(/usr/bin/sips -g pixelHeight "$src" 2>/dev/null | awk '/pixelHeight/ {print $2}')"

  if ! /usr/bin/sips -Z 1024 -s format png "$src" --out "$out_png" >/dev/null 2>&1; then
    rm -rf "$tmp_dir"
    notify "BiteMark" "Could not resize selected image."
    return 1
  fi

  new_w="$(/usr/bin/sips -g pixelWidth "$out_png" 2>/dev/null | awk '/pixelWidth/ {print $2}')"
  new_h="$(/usr/bin/sips -g pixelHeight "$out_png" 2>/dev/null | awk '/pixelHeight/ {print $2}')"

  if BM_PNG="$out_png" /usr/bin/osascript -e 'on run' -e 'set the clipboard to (read (POSIX file (system attribute "BM_PNG")) as «class PNGf»)' -e 'end run' >/dev/null 2>&1; then
    notify "BiteMark — Ready to Paste" "${orig_w}x${orig_h} -> ${new_w}x${new_h}px copied to clipboard."
  else
    notify "BiteMark" "Resized image, but clipboard copy failed."
  fi

  rm -rf "$tmp_dir"
}

# ---------------------------------------------------------------------------
# Action Dispatch (executed cleanly in background with terminal=false)
# ---------------------------------------------------------------------------

ACTION="${1:-}"
PROJECT_DIR="$(read_state "$STATE_PROJECT" "")"
ENABLED="$(read_state "$STATE_ENABLED" "0")"
TOOL="$(read_state "$STATE_TOOL" "cursor")"

if [ -n "$ACTION" ]; then
  case "$ACTION" in
    enable)
      if [ -z "$PROJECT_DIR" ] || [ ! -d "$PROJECT_DIR" ]; then
        PROJECT_DIR="$(pick_project_folder)" || exit 0
        write_state "$STATE_PROJECT" "$PROJECT_DIR"
      fi
      inject_rule_into_file "$(rule_file_for_tool "$PROJECT_DIR" "$TOOL")" "$TOOL"
      write_state "$STATE_ENABLED" "1"
      reset_timer_state
      notify "BiteMark Active" "Injected 12-line savepoint rule into $(basename "$PROJECT_DIR")."
      ;;

    disable)
      if [ -n "$PROJECT_DIR" ] && [ -d "$PROJECT_DIR" ]; then
        remove_rule_from_file "$(rule_file_for_tool "$PROJECT_DIR" "$TOOL")" "$TOOL"
      fi
      write_state "$STATE_ENABLED" "0"
      notify "BiteMark Paused" "Cleanly removed BiteMark marker lines."
      ;;

    pick_project)
      new_dir="$(pick_project_folder)" || exit 0
      if [ "$ENABLED" = "1" ] && [ -n "$PROJECT_DIR" ] && [ -d "$PROJECT_DIR" ]; then
        remove_rule_from_file "$(rule_file_for_tool "$PROJECT_DIR" "$TOOL")" "$TOOL"
      fi
      write_state "$STATE_PROJECT" "$new_dir"
      if [ "$ENABLED" = "1" ]; then
        inject_rule_into_file "$(rule_file_for_tool "$new_dir" "$TOOL")" "$TOOL"
      fi
      reset_timer_state
      notify "BiteMark Project Switched" "Active: $(basename "$new_dir")"
      ;;

    set_tool)
      new_tool="${2:-cursor}"
      if [ "$new_tool" != "$TOOL" ]; then
        if [ "$ENABLED" = "1" ] && [ -n "$PROJECT_DIR" ] && [ -d "$PROJECT_DIR" ]; then
          remove_rule_from_file "$(rule_file_for_tool "$PROJECT_DIR" "$TOOL")" "$TOOL"
          inject_rule_into_file "$(rule_file_for_tool "$PROJECT_DIR" "$new_tool")" "$new_tool"
        fi
        write_state "$STATE_TOOL" "$new_tool"
        notify "BiteMark Target Updated" "$(tool_label "$new_tool")"
      fi
      ;;

    copy_savepoint)
      printf '%s' "savepoint" | /usr/bin/pbcopy
      reset_timer_state
      notify "BiteMark" "Copied 'savepoint' & reset session timer. Paste into chat!"
      ;;

    copy_load)
      printf '%s' "load savepoint" | /usr/bin/pbcopy
      notify "BiteMark" "Copied 'load savepoint'. Paste into a New Chat!"
      ;;

    reset_timer)
      reset_timer_state
      notify "BiteMark" "Session timer and edit counter reset."
      ;;

    shrink_image)
      shrink_image_to_clipboard
      ;;

    set_icon)
      src_icon="$(/usr/bin/osascript -e 'POSIX path of (choose file of type {"public.png", "public.image"} with prompt "Choose your BiteMark icon PNG (e.g. black-on-white logo):")' 2>/dev/null)" || exit 0
      : > "$ICON_ERROR_LOG"
      if converted_b64="$(convert_png_to_template_b64 "$src_icon")" && [ -n "$converted_b64" ]; then
        write_state "$STATE_ICON_B64" "$converted_b64"
        rm -f "$STATE_ICON_DISABLED"
        notify "BiteMark Icon Updated" "Converted to 36x36px @ 144 DPI templateImage."
      else
        notify "BiteMark Icon Error" "Check Icon Settings -> Show Icon Error Log."
      fi
      ;;

    bake_icon)
      b64_to_bake="$(read_state "$STATE_ICON_B64" "$BAKED_ICON_B64")"
      if [ -z "$b64_to_bake" ]; then
        notify "BiteMark" "Set an icon from PNG first before baking."
        exit 0
      fi
      case "$b64_to_bake" in
        *[!A-Za-z0-9+/=]*)
          notify "BiteMark" "Icon data failed validation; refusing to modify script."
          exit 1
          ;;
      esac
      tmp_script="$(mktemp "${CACHE_DIR}/bake.XXXXXX")" || exit 1
      if BM_B64="$b64_to_bake" awk '
        /^BAKED_ICON_B64="/ {
          print "BAKED_ICON_B64=\"" ENVIRON["BM_B64"] "\""
          found = 1
          next
        }
        { print }
        END { if (!found) exit 2 }
      ' "$SCRIPT_PATH" > "$tmp_script" && [ -s "$tmp_script" ] && /bin/bash -n "$tmp_script"; then
        chmod +x "$tmp_script"
        mv "$tmp_script" "$SCRIPT_PATH"
        notify "BiteMark Baked!" "Icon embedded into $(basename "$SCRIPT_PATH") for GitHub."
      else
        rm -f "$tmp_script"
        notify "BiteMark" "Bake failed — original script left untouched."
      fi
      ;;

    hide_icon)
      touch "$STATE_ICON_DISABLED"
      notify "BiteMark" "Showing status dot only."
      ;;

    show_icon_log)
      if [ -s "$ICON_ERROR_LOG" ]; then
        /usr/bin/open -t "$ICON_ERROR_LOG"
      else
        notify "BiteMark" "No icon errors recorded."
      fi
      ;;

    open_savepoint)
      if [ -n "$PROJECT_DIR" ] && [ -f "${PROJECT_DIR}/SAVEPOINT.md" ]; then
        /usr/bin/open "${PROJECT_DIR}/SAVEPOINT.md"
      fi
      ;;
  esac
  exit 0
fi

# ---------------------------------------------------------------------------
# Menu Bar Render (fast <100ms pruned scan)
# ---------------------------------------------------------------------------

# Resolve active custom icon (runtime choice > baked GitHub icon)
ACTIVE_ICON_B64=""
if [ ! -f "$STATE_ICON_DISABLED" ]; then
  if [ -s "$STATE_ICON_B64" ]; then
    ACTIVE_ICON_B64="$(read_state "$STATE_ICON_B64" "")"
  elif [ -n "$BAKED_ICON_B64" ]; then
    ACTIVE_ICON_B64="$BAKED_ICON_B64"
  fi
fi

ELAPSED_MIN=0
EDIT_COUNT=0
STRAY_SHOTS=0
LARGE_SVGS=0
DOT_SYMBOL="circle"
DOT_COLOR="$COLOR_OFF"
HEADER_TEXT="BiteMark — Paused"
STATUS_LINE="Status: Inactive — enable to watch your session"

if [ "$ENABLED" = "1" ] && [ -n "$PROJECT_DIR" ] && [ -d "$PROJECT_DIR" ]; then
  NOW="$(date +%s)"
  START_TS="$(read_state "$STATE_START_TS" "$NOW")"
  case "$START_TS" in
    ''|*[!0-9]*) START_TS="$NOW" ;;
  esac
  if [ ! -f "$STATE_MARKER" ]; then
    touch "$STATE_MARKER" 2>/dev/null || true
  fi

  ELAPSED_SEC=$((NOW - START_TS))
  if [ "$ELAPSED_SEC" -lt 0 ]; then ELAPSED_SEC=0; fi
  ELAPSED_MIN=$((ELAPSED_SEC / 60))

  EDIT_COUNT="$(find "$PROJECT_DIR" \
    \( -name node_modules -o -name .git -o -name .next -o -name .nuxt -o -name .svelte-kit -o -name .turbo -o -name dist -o -name build -o -name out -o -name coverage -o -name .venv -o -name venv -o -name __pycache__ -o -name target -o -name .cache -o -name Pods \) -prune \
    -o -type f -newer "$STATE_MARKER" ! -name 'SAVEPOINT.md' ! -name 'bitemark.mdc' -print 2>/dev/null | wc -l | tr -d ' ')"

  # Fast visual bloat scan (never touches public/, assets/, static/, Desktop, or Downloads)
  STRAY_SHOTS="$(find "$PROJECT_DIR" \
    \( -name node_modules -o -name .git -o -name .next -o -name .nuxt -o -name .svelte-kit -o -name .turbo -o -name dist -o -name build -o -name out -o -name coverage -o -name .venv -o -name venv -o -name __pycache__ -o -name target -o -name .cache -o -name Pods -o -name public -o -name assets -o -name static \) -prune \
    -o -type f \( -iname 'Screenshot*.png' -o -iname 'Screen Shot*.png' -o -iname 'CleanShot*.png' -o -iname 'SCR-*.png' \) -print 2>/dev/null | wc -l | tr -d ' ')"

  LARGE_SVGS="$(find "$PROJECT_DIR" \
    \( -name node_modules -o -name .git -o -name .next -o -name .nuxt -o -name .svelte-kit -o -name .turbo -o -name dist -o -name build -o -name out -o -name coverage -o -name .venv -o -name venv -o -name __pycache__ -o -name target -o -name .cache -o -name Pods -o -name public -o -name assets -o -name static \) -prune \
    -o -type f -iname '*.svg' -size +50k -print 2>/dev/null | wc -l | tr -d ' ')"

  case "$EDIT_COUNT" in ''|*[!0-9]*) EDIT_COUNT=0 ;; esac
  case "$STRAY_SHOTS" in ''|*[!0-9]*) STRAY_SHOTS=0 ;; esac
  case "$LARGE_SVGS" in ''|*[!0-9]*) LARGE_SVGS=0 ;; esac

  DOT_SYMBOL="circle.fill"
  HEADER_TEXT="BiteMark — Active (${ELAPSED_MIN}m | ${EDIT_COUNT} edits)"

  if [ "$ELAPSED_MIN" -ge "$RED_MINUTES" ] || [ "$EDIT_COUNT" -ge "$RED_EDITS" ]; then
    DOT_COLOR="$COLOR_RED"
    STATUS_LINE="Status: Snowball Zone — checkpoint & start a New Chat"
  elif [ "$ELAPSED_MIN" -ge "$AMBER_MINUTES" ] || [ "$EDIT_COUNT" -ge "$AMBER_EDITS" ]; then
    DOT_COLOR="$COLOR_AMBER"
    STATUS_LINE="Status: Getting Heavy — good time to savepoint"
  else
    DOT_COLOR="$COLOR_FRESH"
    STATUS_LINE="Status: Fresh — clean session"
  fi
fi

# Menu Bar Title Line (custom bitten-toast icon + dynamic SF Symbol dot)
if [ -n "$ACTIVE_ICON_B64" ]; then
  echo " :${DOT_SYMBOL}: | templateImage=${ACTIVE_ICON_B64} sfcolor=${DOT_COLOR} sfsize=10"
else
  echo ":${DOT_SYMBOL}: | sfcolor=${DOT_COLOR} sfsize=12"
fi

echo "---"
echo "${HEADER_TEXT}"
echo "---"
echo "${STATUS_LINE}"

if [ -n "$PROJECT_DIR" ] && [ -d "$PROJECT_DIR" ]; then
  echo "Active Project: $(basename "$PROJECT_DIR")"
else
  echo "Active Project: None selected"
fi

if [ "$ENABLED" = "1" ] && { [ "$STRAY_SHOTS" -gt 0 ] || [ "$LARGE_SVGS" -gt 0 ]; }; then
  BLOAT_PARTS=""
  if [ "$STRAY_SHOTS" -gt 0 ]; then
    BLOAT_PARTS="${STRAY_SHOTS} stray screenshot(s)"
  fi
  if [ "$LARGE_SVGS" -gt 0 ]; then
    if [ -n "$BLOAT_PARTS" ]; then BLOAT_PARTS="${BLOAT_PARTS}, "; fi
    BLOAT_PARTS="${BLOAT_PARTS}${LARGE_SVGS} large SVG(s)"
  fi
  echo "Visual Alert: ${BLOAT_PARTS} | color=${COLOR_AMBER}"
fi

echo "---"

if [ "$ENABLED" = "1" ] && [ -n "$PROJECT_DIR" ] && [ -d "$PROJECT_DIR" ]; then
  echo "Disable BiteMark Rule (Clean Remove) | bash=\"${SCRIPT_PATH}\" param1=disable terminal=false refresh=true"
else
  echo "Enable BiteMark Rule (Inject 12-Line Rule) | bash=\"${SCRIPT_PATH}\" param1=enable terminal=false refresh=true"
fi

echo "Copy \"savepoint\" Prompt & Reset Timer | bash=\"${SCRIPT_PATH}\" param1=copy_savepoint terminal=false refresh=true"
echo "Copy \"load savepoint\" Starter | bash=\"${SCRIPT_PATH}\" param1=copy_load terminal=false refresh=true"
echo "Shrink Image for AI (1024px -> Clipboard) | bash=\"${SCRIPT_PATH}\" param1=shrink_image terminal=false refresh=false"

echo "---"
echo "Switch Project Folder... | bash=\"${SCRIPT_PATH}\" param1=pick_project terminal=false refresh=true"

echo "Target Tool: $(tool_label "$TOOL")"
for t in cursor claude windsurf agents; do
  mark=""
  if [ "$t" = "$TOOL" ]; then mark="✓ "; fi
  echo "--${mark}$(tool_label "$t") | bash=\"${SCRIPT_PATH}\" param1=set_tool param2=${t} terminal=false refresh=true"
done

echo "Reset Timer Only | bash=\"${SCRIPT_PATH}\" param1=reset_timer terminal=false refresh=true"

if [ -n "$PROJECT_DIR" ] && [ -f "${PROJECT_DIR}/SAVEPOINT.md" ]; then
  echo "Open SAVEPOINT.md | bash=\"${SCRIPT_PATH}\" param1=open_savepoint terminal=false refresh=false"
fi

echo "Icon Settings"
echo "--Set Icon from PNG... | bash=\"${SCRIPT_PATH}\" param1=set_icon terminal=false refresh=true"
echo "--Bake Icon into Script (for GitHub) | bash=\"${SCRIPT_PATH}\" param1=bake_icon terminal=false refresh=true"
echo "--Hide Custom Icon (Dot Only) | bash=\"${SCRIPT_PATH}\" param1=hide_icon terminal=false refresh=true"
if [ -s "$ICON_ERROR_LOG" ]; then
  echo "--Show Icon Error Log | bash=\"${SCRIPT_PATH}\" param1=show_icon_log terminal=false refresh=false"
fi

echo "---"
echo "GitHub: mirogsix/bitemark | href=https://github.com/mirogsix/bitemark"
