#!/usr/bin/env bash
# Copilot key (Super+Shift+F23, keycode 201) -> Claude desktop.
# Focus the existing window if there is one, otherwise launch it.
# (dispatch is Lua here, hence hyprctl eval)
addr=$(hyprctl clients -j | jq -r '[.[] | select(.class == "com.anthropic.Claude")][0].address // empty')
if [[ -n $addr ]]; then
    hyprctl eval "hl.dispatch(hl.dsp.focus({ window = 'address:$addr' }))" >/dev/null
else
    setsid -f claude-desktop >/dev/null 2>&1
fi
