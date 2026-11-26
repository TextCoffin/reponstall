#!/bin/bash

# Colors
PURPLE='\033[0;35m'
GREEN='\033[0;32m'
NC='\033[0m' # No Color

purpleoutput() { # For cool colored output, duh UwU
  echo -e "${PURPLE}[INFO]${NC} $1"
}
success() {
  echo -e "${GREEN}[OK]${NC} ${BOLD}$1${NC}"
}

banner() {
    echo -e "${PURPLE}${BOLD}"
    echo "====================================================="
    echo "   REPONSTALL - TextCoffin's VXWM Config Installer   "
    echo "====================================================="
    echo -e "${NC}"
}

