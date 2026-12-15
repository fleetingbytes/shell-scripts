#!/usr/bin/env sh

# Usage: set-keyb.sh colemak
#        set-keyb.sh us
#
# run in VT: sets either Colemak-DH or the US layout
# run in X: sets either the US layout or my two Colemak layouts (Colemak-DH, Colemak-DH-CZ)
# in both cases it sets the delay and repeat rate to "fast" (250, 30)


# Core command to swap my two colemak layouts (Colemak-DH, Colemak-DH-CZ)
# with the standard US keyboard layout in X11.
swap_x11_layout() {
    if [ "$layout" = "colemak" ]; then
        # Colemak-DH-CZ is located in my user's local xkb directory,
        # and there is no precompiled version of it.
        # Hence, we need to use the -print option to output the uncompiled code
        # to stdout and let the xkb compiler read it; (we set its `source` to `-`)
        setxkbmap -model pc105 \
                  -layout us,cz_colemak \
                  -variant colemak_dh,colemak_dh_cz \
                  -option caps:escape_shifted_capslock \
                  -option grp:alt_shift_toggle \
                  -option fkeys:basic_13_24 \
                  -print | \
        xkbcomp -w0 -I"${XDG_CONFIG_HOME:-$HOME/.config}/xkb" - "$DISPLAY"
    else
        setxkbmap -model pc105 \
                  -layout us \
                  -option ""
    fi
    xset r rate 250 30
}


swap_vt_layout() {
    echo "Setting virtual terminal keyboard layout" >&2
    if [ "$layout" = "colemak" ]; then
        kbdcontrol -r fast -l colemak-dh.iso.acc.kbd || true
    else
        kbdcontrol -r fast -l us.acc.kbd || true
    fi
}


# Swap the keyboard layout
layout=$1
case "$(tty 2>/dev/null)" in
    /dev/ttyv* | /dev/console | /dev/tty*)
        # We are on a virtual console
        if command -v kbdmap >/dev/null 2>&1; then
            swap_vt_layout
        fi
        ;;
    *)
        # We are not on a virtual console, this could be X11, SSH, tmux, etc.
        if command -v setxkbmap >/dev/null 2>&1; then
            swap_x11_layout
        fi
        ;;
esac
