#!/bin/bash

if [ "$INSTALL_OPTIONAL_PKGS" == "yes" ]; then
	sudo emerge --noreplace sys-devel/bc
else
	echo "skip..."
fi

sudo emerge --noreplace \
	x11-misc/dmenu \
	x11-misc/xclip \
	media-gfx/maim \
	media-sound/playerctl \
	x11-terms/kitty \
	x11-misc/wmctrl \
	x11-misc/xdotool \
	media-gfx/imagemagick
