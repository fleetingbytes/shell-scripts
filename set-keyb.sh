#!/usr/bin/env sh

# run in VT: toggle between US layout and Colemak-DH
# run in X: toggle between US layout and my two Colemak layouts (Colemak-DH, Colemak-DH-CZ)
# in both cases it sets the delay and repeat rate to "fast" (250, 30)


# Core command to swap my two colemak layouts (Colemak-DH, Colemak-DH-CZ)
# with the standard US keyboard layout in X11.
swap_x11_layout() {
    if [ "$layout" = "colemak" ]; then
        # Colemak-DH-CZ is located in my user's local xkb directory,
        # and there is no precompiled version of it.
        # Hence, we need to use the -print option to output the uncompiled code
        # to stdin and let the xkb compiler read it
        setxkbmap -model pc105 \
                  -layout us,cz \
                  -variant colemak_dh,colemak_dh_cz \
                  -option caps:escape_shifted_capslock \
                  -option grp:alt_shift_toggle \
                  -option fkeys:basic_13_24 \
                  -print | \
        # xkbcomp [option] source [destination]
        xkbcomp -w0 -I"$XDG_CONFIG_HOME/xkb" - "$DISPLAY" \
        2>/dev/null || true
    else
        setxkbmap -model pc105 \
                  -layout us \
                  -opotion "" \
                  2>/dev/null || true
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
