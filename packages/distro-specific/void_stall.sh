#!/bin/bash

if [ "$INSTALL_OPTIONAL_PKGS" == "yes" ]; then
	sudo xbps-install -Sy bc
else
	echo "skip..."
fi

sudo xbps-install -Sy dmenu xclip maim playerctl kitty wmctrl xdotool ImageMagick # UwU i LOOOVE xbps
