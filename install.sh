#!/bin/bash 
# script ver 1.4br

#check directory
SCRIPT_DIR="$(dirname "$(readlink -f "$0")")"

if [ -f "$SCRIPT_DIR/install.sh" ]; then
	source "$SCRIPT_DIR/install.sh"
else
	echo "error - install.sh not found"
	exit 1
fi

export INSTALL_OPTIONAL_PKGS


if [ -f /etc/os-release ]; then 
	source /etc/os-release # variable import
        
	case "$ID" in # this variable holds a short distro name
                ubuntu|debian)
                echo "starting debian installation"
		bash "$SCRIPT_DIR/packages/debian_stall.sh"
                ;;
    arch)
                echo "starting arch installation"
		bash "$SCRIPT_DIR/packages/arch_stall.sh"
                ;;
		opensuse*|suse)
		            echo "starting opensuse installation"
		bash "$SCRIPT_DIR/packages/opensuse_stall.sh"
		            ;;
    void)
                echo "starting void installation"
    bash "$SCRIPT_DIR/packages/void_stall.sh" # UwU
                ;;
	*)
		
		# backup for ID
		if [[ "$ID_LIKE" == "suse" ]]; then
	   		 bash "$SCRIPT_DIR/opensuse_stall.sh"
		elif [[ "$ID_LIKE" == "debian" ]]; then
			bash "$SCRIPT_DIR/debian_stall.sh"
		else
		echo "script doesn't support this distro, im sorry, please create an issue on Github"
                exit 1
		fi
		;;

esac

else
        echo "os-release doesnt exists, is your system okay?"
	exit 1
fi
