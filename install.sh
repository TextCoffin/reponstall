#!/bin/bash 
# script ver 1.6

# Check the directory
SCRIPT_DIR="$(dirname "$(readlink -f "$0")")"

# For color output
if [ -f "$SCRIPT_DIR/misc/decorations.sh" ]; then
    source "$SCRIPT_DIR/misc/decorations.sh"
else
    echo "error - decorations.sh not found!"
    exit 1
fi
# Main installation script
if [ -f "$SCRIPT_DIR/packages/hyperscript.sh" ]; then
	source "$SCRIPT_DIR/packages/hyperscript.sh"
else
	error "error - hyperscript.sh not found!"
	exit 1
fi

export INSTALL_OPTIONAL_PKGS

banner

if [ -f /etc/os-release ]; then 
	source /etc/os-release # variable import
        
	case "$ID" in # this variable holds a short distro name
                ubuntu|debian)
                purpleoutput "starting debian installation"
		bash "$SCRIPT_DIR/packages/distro-specific/debian_stall.sh"
                ;;
    arch)
                purpleoutput "starting arch installation"
		bash "$SCRIPT_DIR/packages/distro-specific/arch_stall.sh"
                ;;
		opensuse*|suse)
		            purpleoutput "starting opensuse installation"
		bash "$SCRIPT_DIR/packages/distro-specific/opensuse_stall.sh"
		            ;;
    void)
                purpleoutput "starting void installation"
    bash "$SCRIPT_DIR/packages/distro-specific/void_stall.sh" # UwU
                ;;
    gentoo)
                purpleoutput "starting gentoo installation"
    bash "$SCRIPT_DIR/packages/distro-specific/gentoo_stall.sh"
                ;;
	*)
		
		# backup for ID
		if [[ "$ID_LIKE" == "suse" ]]; then
	   		 bash "$SCRIPT_DIR/packages/distro-specific/opensuse_stall.sh"
		elif [[ "$ID_LIKE" == "debian" ]]; then
			bash "$SCRIPT_DIR/packages/distro-specific/debian_stall.sh"
		else
		error "script doesn't support this distro, im sorry, please create an issue on Github"
                exit 1
		fi
		;;

esac

else
        error "os-release doesnt exists, is your system okay?"
	exit 1
fi
