#!/bin/bash

if [ -z "$*" ]; then # FIRST TASK
    echo "3210047"
    exit 0
fi
                                                        #ALLA3E THN BUBBLE ME THN BUILD-IN SORT TOIU BASH!!!!!
#echo "$@" # DEBUG MESSAGE
FILENAME=""
ID=-1
FIRSTNAMES=0
LASTNAMES=0
BROWSERS=0
DATE_A=""
DATE_B=""

fileCheck() { # An error handling function for files
    local FILE="$1"
    if [ ! -f "$FILENAME" ]; then # Checks if the file exists
        #echo "ERROR: file not found" #DEBUG
        exit 1
    fi
    if [ ! -s "$FILENAME" ]; then # Checks if the file has something written on it
        #echo "ERROR: file is empty" #DEBUG
        exit 1
    fi
    if [ ! -r "$FILENAME" ]; then # Checks if the file is readable
        #echo "ERROR: file not readable" #DEBUG
        exit 1
    fi
    #echo "File exists" #DEBUG
    #echo "File has contents" #DEBUG
    #echo "File is readable" #DEBUG
    #echo "File in good condition. You may Proceed" #DEBUG
}

while [ $# -gt 0 ]; do # Parses the arguments
    #echo $1 # DEBUG MESSAGE
    if [ $1 = "-f" ]; then # TASK A)
        FILENAME="$2"
    elif [ $1 = "-id" ]; then # TASK B)
        ID="$2"
        #echo "$ID" #DEBUG
    elif [ $1 = "--firstnames" ]; then # TASK C)
        FIRSTNAMES=1
        shift 1
        continue
    elif [ $1 = "--lastnames" ]; then # TASK D)
        LASTNAMES=1
        shift 1
        continue
    elif [ $1 = "--born-since" ]; then
        DATE_A="$2"
        #echo "$DATE_A" #DEBUG
    elif [ $1 = "--born-until" ]; then
        DATE_B="$2"
        #echo "$DATE_B" #DEBUG
    elif [ $1 = "--browsers" ]; then # TASK F)
        BROWSERS=1
        shift 1
        continue
    fi
    shift 2
done

#echo "$1" #DEBUG

if [ "$ID" -gt 0 ]; then # TASK B IMPLEMENTATION
    #echo "ID GIVEN" #DEBUG
    fileCheck "$FILENAME" # Checks the condition of the file
    #echo "FILENAME ALSO GIVEN"
    mapfile -t LINES < "$FILENAME" # Saves each line as an array element
    for LINE in "${LINES[@]}"; do # Parses all lines
        #echo "Line parsed" #DEBUG
        if [ "${LINE:0:1}" = "#" ]; then # Ignores comments
            continue
        fi
        IFS='|' read -ra PARTS <<< "$LINE"
        #echo $PARTS #DEBUG MESSAGE
        if [ ${PARTS[0]} -eq $ID ]; then # Ignores comments
            echo "${PARTS[2]} ${PARTS[1]} ${PARTS[4]}"
            exit 0
        fi
    done
    exit 1
elif [ "$FIRSTNAMES" -eq 1 ]; then # TASK C IMPLEMENTATION
    #echo "FIRST NAMES GIVEN" #DEBUG
    fileCheck "$FILENAME" # Checks the condition of the file
    mapfile -t LINES < <(grep -v '^#' "$FILENAME" | cut -d'|' -f3 | sort -u) # sorts and cleans each line based on the first name
    for LINE in "${LINES[@]}"; do
        echo "$LINE"
    done
    exit 0
elif [ "$LASTNAMES" -eq 1 ]; then # TASK D IMPLEMENTATION
    #echo "LAST NAMES GIVEN" #DEBUG
    fileCheck "$FILENAME" # Checks the condition of the file
    mapfile -t LINES < <(grep -v '^#' "$FILENAME" | cut -d'|' -f2 | sort -u) # sorts and cleans each line based on the last name
    for LINE in "${LINES[@]}"; do
        echo "$LINE"
    done
    exit 0

elif [ -n "$DATE_A" ] || [ -n "$DATE_B" ]; then
    #echo "DATES GIVEN" #DEBUG
    fileCheck "$FILENAME" # Checks the condition of the file
    mapfile -t LINES < "$FILENAME" # Saves each line as an array element
    for LINE in "${LINES[@]}"; do # Parses all lines
        #echo "Line parsed" #DEBUG
        if [ "${LINE:0:1}" = "#" ]; then # Ignores comments
            continue
        fi
        IFS='|' read -ra PARTS <<< "$LINE"
        #echo $PARTS #DEBUG MESSAGE
        if [ -n "$DATE_A" ] && [ -n "$DATE_B" ]; then
            if [[ "${PARTS[4]}" > "$DATE_A" || "${PARTS[4]}" = "$DATE_A" ]] && [[ "${PARTS[4]}" < "$DATE_B" || "${PARTS[4]}" = "$DATE_B" ]]; then
                echo "$LINE"
            fi
        elif [ -n "$DATE_A" ]; then
            if [[ "${PARTS[4]}" > "$DATE_A" || "${PARTS[4]}" = "$DATE_A" ]]; then
                echo "$LINE"
            fi
        elif [ -n "$DATE_B" ]; then
            if [[ "${PARTS[4]}" < "$DATE_B" || "${PARTS[4]}" = "$DATE_B" ]]; then
                echo "$LINE"
            fi
        fi
    done
    exit 0
elif [ "$BROWSERS" -eq 1 ]; then #TASK F IMPLEMENTATION
    #echo "BROWSERS GIVEN" #DEBUG
    fileCheck "$FILENAME" # Checks the condition of the file
    mapfile -t LINES < <(grep -v '^#' "$FILENAME" | cut -d'|' -f8 | sort ) # sorts and cleans each line based on the browser
    count=0 # a count for each broweser
    current="$LINES" # each browser that is checked inside the loop (starting value: the first browser in the array)
    #echo "$LINES" #DEBUG
    #echo "$count" #DEBUG
    for LINE in "${LINES[@]}"; do
        if [ "$current" = "$LINE" ]; then
            ((count++))
        else
            echo "${current} ${count}"
            current="$LINE"
            count=1
        fi
    done
    echo "${current} ${count}" # prints the last alphabeticaly browser after the loop ends
    exit 0
elif [ ! -z "$FILENAME" ] && [ "$ID" -eq -1 ]; then # TASK A IMPLEMENTATION
    #echo "ONLY FILE NAME GIVEN" #DEBUG
    fileCheck "$FILENAME"
    mapfile -t LINES < "$FILENAME" # Saves each line as an array element
    for LINE in "${LINES[@]}"; do # Parses all lines
        if [ ! "${LINE:0:1}" = "#" ]; then # Ignores comments
            echo "$LINE"
        fi
    done
    exit 0
fi
