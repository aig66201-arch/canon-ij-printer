#!/data/data/com.termux/files/usr/bin/bash

BASE="$HOME/canon-g1010"
TERMUX_USB="$PREFIX/bin/termux-usb"
WELCOME_FILE="$BASE/.welcome_shown"

RESET='\033[0m'
BOLD='\033[1m'
DIM='\033[2m'
CYAN='\033[1;36m'
MAGENTA='\033[1;35m'
YELLOW='\033[1;33m'
GREEN='\033[1;32m'
RED='\033[1;31m'
WHITE='\033[1;37m'
GRAY='\033[0;37m'

show_intro() {
    for FRAME in 1 2 3 4 5 6 7 8; do
        clear
        echo
        echo -e "${BOLD}${CYAN}        CANON IJ MAINTENANCE TOOL${RESET}"
        echo -e "${DIM}             ANDROID • USB OTG${RESET}"
        echo
        echo -e "              ${CYAN}┌─────────────┐${RESET}"
        echo -e "              ${CYAN}│             │${RESET}"
        echo -e "              ${CYAN}│   CANON     │${RESET}"
        echo -e "              ${CYAN}│             │${RESET}"
        echo -e "              ${CYAN}└──────┬──────┘${RESET}"
        case "$FRAME" in
            1|2)
                echo -e "                    ${GRAY}│${RESET}"
                echo -e "                 ${GRAY}───┴───${RESET}"
                ;;
            3|4)
                echo -e "                    ${CYAN}│${RESET}"
                echo -e "                 ${CYAN}───┴───${RESET}"
                echo -e "                   ${CYAN}╱${RESET}"
                ;;
            5|6)
                echo -e "                    ${MAGENTA}│${RESET}"
                echo -e "                 ${MAGENTA}───┴───${RESET}"
                echo -e "                 ${MAGENTA}╱${RESET}"
                ;;
            7|8)
                echo -e "                    ${YELLOW}│${RESET}"
                echo -e "                 ${YELLOW}───┴───${RESET}"
                echo -e "                ${YELLOW}┌─────────┐${RESET}"
                echo -e "                ${YELLOW}│  PAPER  │${RESET}"
                echo -e "                ${YELLOW}└─────────┘${RESET}"
                ;;
        esac
        echo
        case "$FRAME" in
            1|2) echo -e "              ${DIM}Preparing maintenance...${RESET}" ;;
            3|4) echo -e "              ${CYAN}CYAN${RESET} ${DIM}• Preparing...${RESET}" ;;
            5|6) echo -e "              ${MAGENTA}MAGENTA${RESET} ${DIM}• Preparing...${RESET}" ;;
            7|8) echo -e "              ${YELLOW}YELLOW${RESET} ${DIM}• Ready${RESET}" ;;
        esac
        sleep 0.12
    done

    sleep 0.4
    clear
    echo
    echo -e "${BOLD}${CYAN}CANON IJ MAINTENANCE TOOL${RESET}"
    echo -e "${DIM}Android • USB OTG • Printer Maintenance${RESET}"
    echo
    echo -e "${BOLD}${MAGENTA}Developed by Patrick Juan${RESET}"
    echo -e "${GRAY}Bachelor of Science in Accounting Information System${RESET}"
    echo -e "${GRAY}3rd Year • 1st Semester${RESET}"
    echo -e "${GRAY}September 26, 2026${RESET}"
    echo
    echo -e "${BOLD}${YELLOW}Why this tool was created${RESET}"
    echo -e "${WHITE}A small Android + USB OTG maintenance utility${RESET}"
    echo -e "${WHITE}for Canon printers when a computer is not available.${RESET}"
    echo -e "${WHITE}It allows supported IJ maintenance commands to be${RESET}"
    echo -e "${WHITE}sent directly from an Android phone through OTG.${RESET}"
    echo
    echo -e "${DIM}Compatibility depends on the Canon model and its${RESET}"
    echo -e "${DIM}supported IJ maintenance communication.${RESET}"
    echo
    echo -e "${GREEN}Ready.${RESET}"
    sleep 2
}

find_printer() {
    for DEV in /sys/bus/usb/devices/*; do
        [ -f "$DEV/idVendor" ] || continue
        [ -f "$DEV/idProduct" ] || continue
        VID=$(cat "$DEV/idVendor" 2>/dev/null)
        PID=$(cat "$DEV/idProduct" 2>/dev/null)
        if [ "$VID" = "04a9" ] && [ "$PID" = "183c" ]; then
            BUSNUM=$(cat "$DEV/busnum" 2>/dev/null)
            DEVNUM=$(cat "$DEV/devnum" 2>/dev/null)
            if [ -n "$BUSNUM" ] && [ -n "$DEVNUM" ]; then
                printf "/dev/bus/usb/%03d/%03d\n" "$BUSNUM" "$DEVNUM"
                return 0
            fi
        fi
    done

    "$TERMUX_USB" -l 2>/dev/null |
        sed -n 's/.*\(\/dev\/bus\/usb\/[0-9][0-9][0-9]\/[0-9][0-9][0-9]\).*/\1/p' |
        head -n 1
}

show_info() {
    local CHOICE="$1"
    clear
    echo
    echo -e "${BOLD}${CYAN}CANON IJ MAINTENANCE${RESET}"
    echo -e "${DIM}────────────────────────────────────────────${RESET}"
    echo

    case "$CHOICE" in
        1)
            echo -e "${BOLD}${CYAN}1  NOZZLE CHECK${RESET}"
            echo
            echo -e "${WHITE}Prints a diagnostic pattern used to check${RESET}"
            echo -e "${WHITE}whether the printer's nozzles are producing${RESET}"
            echo -e "${WHITE}ink correctly.${RESET}"
            echo
            echo -e "${DIM}Recommended when checking print quality or${RESET}"
            echo -e "${DIM}after cleaning the ink system.${RESET}"
            ;;
        2)
            echo -e "${BOLD}${MAGENTA}2  BLACK INK CLEANING${RESET}"
            echo
            echo -e "${WHITE}Cleans the black ink system to help restore${RESET}"
            echo -e "${WHITE}proper black ink flow.${RESET}"
            ;;
        3)
            echo -e "${BOLD}${MAGENTA}3  COLOR INK CLEANING${RESET}"
            echo
            echo -e "${WHITE}Cleans the cyan, magenta, and yellow ink system.${RESET}"
            ;;
        4)
            echo -e "${BOLD}${MAGENTA}4  FULL INK CLEANING${RESET}"
            echo
            echo -e "${WHITE}Cleans both the black and color ink systems.${RESET}"
            ;;
        5)
            echo -e "${BOLD}${YELLOW}5  COLOR DEEP CLEANING${RESET}"
            echo
            echo -e "${WHITE}Performs a deeper cleaning of the cyan,${RESET}"
            echo -e "${WHITE}magenta, and yellow ink system.${RESET}"
            echo
            echo -e "${YELLOW}WARNING:${RESET} ${DIM}This may consume more ink.${RESET}"
            ;;
        6)
            echo -e "${BOLD}${YELLOW}6  FULL DEEP CLEANING${RESET}"
            echo
            echo -e "${WHITE}Performs a deeper cleaning of both black${RESET}"
            echo -e "${WHITE}and color ink systems.${RESET}"
            echo
            echo -e "${YELLOW}WARNING:${RESET} ${DIM}This may consume more ink.${RESET}"
            ;;
        7)
            echo -e "${BOLD}${CYAN}7  ROLLER CLEANING${RESET}"
            echo
            echo -e "${WHITE}Runs the printer's paper-feed roller cleaning procedure.${RESET}"
            ;;
        8)
            echo -e "${BOLD}${CYAN}8  BOTTOM PLATE CLEANING${RESET}"
            echo
            echo -e "${WHITE}Runs the printer's bottom-plate cleaning procedure.${RESET}"
            ;;
        9)
            echo -e "${BOLD}${YELLOW}9  POWER OFF${RESET}"
            echo
            echo -e "${WHITE}Sends the Canon power-off maintenance command.${RESET}"
            echo
            echo -e "${YELLOW}WARNING:${RESET} ${DIM}The printer will be instructed to shut down.${RESET}"
            ;;
    esac
    echo
    echo -e "${DIM}────────────────────────────────────────────${RESET}"
}

confirm_operation() {
    local CHOICE="$1"
    local TITLE="$2"

    echo
    echo -e "${BOLD}${YELLOW}CONFIRM MAINTENANCE${RESET}"
    echo -e "${DIM}────────────────────────────────────────────${RESET}"
    echo
    echo -e "  Operation: ${BOLD}${WHITE}${TITLE}${RESET}"
    echo
    case "$CHOICE" in
        5|6)
            echo -e "  ${YELLOW}This is a deep cleaning operation.${RESET}"
            echo -e "  ${DIM}It may consume more ink than regular cleaning.${RESET}"
            echo ;;
        9)
            echo -e "  ${YELLOW}The printer will be instructed to power off.${RESET}"
            echo ;;
    esac

    read -r -p "$(printf "${CYAN}  Continue with this operation? ${WHITE}[y/N]: ${RESET}")" ANSWER
    case "$ANSWER" in
        y|Y|yes|YES|Yes) return 0 ;;
        *) echo; echo -e "${YELLOW}Operation cancelled.${RESET}"; sleep 1; return 1 ;;
    esac
}

show_success() {
    local TITLE="$1"
    clear
    echo
    echo -e "${BOLD}${GREEN}╭──────────────────────────────────────────╮${RESET}"
    echo -e "${BOLD}${GREEN}│                  SUCCESS                 │${RESET}"
    echo -e "${BOLD}${GREEN}╰──────────────────────────────────────────╯${RESET}"
    echo
    echo -e "  ${GREEN}✓${RESET} ${WHITE}Maintenance command sent successfully.${RESET}"
    echo
    echo -e "  ${DIM}Operation:${RESET} ${WHITE}${TITLE}${RESET}"
    echo -e "  ${DIM}Printer:  ${RESET} ${WHITE}Canon G1010 series${RESET}"
    echo -e "  ${DIM}Connection:${RESET} ${WHITE}USB OTG${RESET}"
    echo
    echo -e "  ${DIM}The printer may continue processing the${RESET}"
    echo -e "  ${DIM}maintenance operation after this message.${RESET}"
    echo
    read -r -p "$(printf "${CYAN}Press Enter to return to the menu...${RESET}")"
}

show_error() {
    local MESSAGE="$1"
    clear
    echo
    echo -e "${BOLD}${RED}╭──────────────────────────────────────────╮${RESET}"
    echo -e "${BOLD}${RED}│                   ERROR                  │${RESET}"
    echo -e "${BOLD}${RED}╰──────────────────────────────────────────╯${RESET}"
    echo
    echo -e "  ${RED}✗${RESET} ${WHITE}${MESSAGE}${RESET}"
    echo
    read -r -p "$(printf "${CYAN}Press Enter to return to the menu...${RESET}")"
}

show_menu() {
    clear
    echo
    echo -e "${BOLD}${CYAN}╭──────────────────────────────────────────╮${RESET}"
    echo -e "${BOLD}${CYAN}│${WHITE}        CANON IJ MAINTENANCE TOOL       ${CYAN}│${RESET}"
    echo -e "${BOLD}${CYAN}│${DIM}          ANDROID • USB OTG             ${CYAN}│${RESET}"
    echo -e "${BOLD}${CYAN}╰──────────────────────────────────────────╯${RESET}"
    echo
    echo -e "${BOLD}${CYAN}  DIAGNOSTICS${RESET}"
    echo -e "${DIM}  ─────────────────────────────────────────${RESET}"
    echo -e "  ${CYAN}1${RESET}  ${WHITE}Nozzle Check${RESET}"
    echo -e "     ${DIM}Print a diagnostic pattern to check ink flow.${RESET}"
    echo
    echo -e "${BOLD}${MAGENTA}  INK CLEANING${RESET}"
    echo -e "${DIM}  ─────────────────────────────────────────${RESET}"
    echo -e "  ${MAGENTA}2${RESET}  ${WHITE}Black Ink Cleaning${RESET}"
    echo -e "     ${DIM}Clean the black ink system.${RESET}"
    echo
    echo -e "  ${MAGENTA}3${RESET}  ${WHITE}Color Ink Cleaning${RESET}"
    echo -e "     ${DIM}Clean cyan, magenta, and yellow ink.${RESET}"
    echo
    echo -e "  ${MAGENTA}4${RESET}  ${WHITE}Full Ink Cleaning${RESET}"
    echo -e "     ${DIM}Clean both black and color ink systems.${RESET}"
    echo
    echo -e "${BOLD}${YELLOW}  DEEP CLEANING${RESET}"
    echo -e "${DIM}  ─────────────────────────────────────────${RESET}"
    echo -e "  ${YELLOW}5${RESET}  ${WHITE}Color Deep Cleaning${RESET}"
    echo -e "     ${DIM}Deep-clean the cyan, magenta, and yellow system.${RESET}"
    echo
    echo -e "  ${YELLOW}6${RESET}  ${WHITE}Full Deep Cleaning${RESET}"
    echo -e "     ${DIM}Deep-clean both black and color systems.${RESET}"
    echo
    echo -e "${BOLD}${CYAN}  PAPER & PRINTER MECHANISM${RESET}"
    echo -e "${DIM}  ─────────────────────────────────────────${RESET}"
    echo -e "  ${CYAN}7${RESET}  ${WHITE}Roller Cleaning${RESET}"
    echo -e "     ${DIM}Clean the paper-feed rollers.${RESET}"
    echo
    echo -e "  ${CYAN}8${RESET}  ${WHITE}Bottom Plate Cleaning${RESET}"
    echo -e "     ${DIM}Clean the printer's bottom plate area.${RESET}"
    echo
    echo -e "${BOLD}${YELLOW}  POWER${RESET}"
    echo -e "${DIM}  ─────────────────────────────────────────${RESET}"
    echo -e "  ${YELLOW}9${RESET}  ${WHITE}Power Off${RESET}"
    echo -e "     ${DIM}Send the printer's power-off command.${RESET}"
    echo
    echo -e "${DIM}  ─────────────────────────────────────────${RESET}"
    echo -e "  ${GRAY}0${RESET}  ${WHITE}Exit${RESET}"
    echo
}

mkdir -p "$BASE"

if [ ! -f "$WELCOME_FILE" ]; then
    show_intro
    touch "$WELCOME_FILE"
fi

while true; do
    show_menu
    echo -ne "${BOLD}${CYAN}  Select an operation ${WHITE}[0-9]: ${RESET}"
    read -r CHOICE

    case "$CHOICE" in
        0) clear; echo; echo -e "${CYAN}Thank you for using Canon IJ Maintenance Tool.${RESET}"; echo; exit 0 ;;
        1) TITLE="Nozzle Check" ;;
        2) TITLE="Black Ink Cleaning" ;;
        3) TITLE="Color Ink Cleaning" ;;
        4) TITLE="Full Ink Cleaning" ;;
        5) TITLE="Color Deep Cleaning" ;;
        6) TITLE="Full Deep Cleaning" ;;
        7) TITLE="Roller Cleaning" ;;
        8) TITLE="Bottom Plate Cleaning" ;;
        9) TITLE="Power Off" ;;
        *) echo; echo -e "${RED}Invalid selection.${RESET}"; echo -e "${DIM}Please choose a number from 0 to 9.${RESET}"; sleep 1; continue ;;
    esac

    show_info "$CHOICE"
    if ! confirm_operation "$CHOICE" "$TITLE"; then
        continue
    fi

    clear
    echo
    echo -e "${BOLD}${CYAN}Preparing USB maintenance connection...${RESET}"
    echo

    DEVICE=$(find_printer)

    if [ -z "$DEVICE" ]; then
        show_error "Canon G1010 was not detected. Connect the printer through USB OTG and try again."
        continue
    fi

    echo -e "  ${GREEN}✓${RESET} Canon printer detected."
    echo -e "  ${DIM}USB device:${RESET} ${WHITE}${DEVICE}${RESET}"
    echo
    echo -e "${YELLOW}Requesting USB permission...${RESET}"
    "$TERMUX_USB" -r "$DEVICE" >/dev/null 2>&1

    if [ $? -ne 0 ]; then
        show_error "USB permission was not granted."
        continue
    fi

    echo -e "${GREEN}✓ USB permission granted.${RESET}"
    echo
    echo -e "${CYAN}Sending ${WHITE}${TITLE}${CYAN}...${RESET}"
    echo

    CANON_OPERATION="$CHOICE" \
    "$TERMUX_USB" -e \
    "python -u $BASE/maintenance.py" \
    "$DEVICE"

    RESULT=$?

    if [ "$RESULT" -eq 0 ]; then
        show_success "$TITLE"
    else
        show_error "The maintenance command returned an error (exit code $RESULT)."
    fi
done
