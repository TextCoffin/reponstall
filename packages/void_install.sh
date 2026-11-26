#!/bin/bash

if [ "$INSTALL_OPTIONAL_PKGS" == "yes" ]; then
	sudo xbps-install -S bc
else
	echo "skip..."
fi

sudo xbps-install -S dmenu xclip maim playerctl kitty wmctrl xdotool ImageMagick

