#!/usr/bin/bash
set -x

# Mapping of Russian characters to English based on keyboard layout
declare -A char_map=(
    ["й"]="q" ["ц"]="w" ["у"]="e" ["к"]="r" ["е"]="t" ["н"]="y" ["г"]="u" ["ш"]="i" ["щ"]="o" ["з"]="p"
    ["ф"]="a" ["ы"]="s" ["в"]="d" ["а"]="f" ["п"]="g" ["р"]="h" ["о"]="j" ["л"]="k" ["д"]="l"
    ["я"]="z" ["ч"]="x" ["с"]="c" ["м"]="v" ["и"]="b" ["т"]="n" ["ь"]="m"
)

# Function to translate a string from Russian to English layout
translate_layout() {
    local input="$1"
    local output=""
    local char

    for (( i=0; i<${#input}; i++ )); do
        char="${input:$i:1}"
        if [[ "${char_map[$char]}" ]]; then
            output+="${char_map[$char]}"
        else
            output+="$char"
        fi
    done

    echo "$output"
}

# Read user command
while true; do
    read -p '$ ' cmd
    translated_cmd=$(translate_layout "$cmd")
    eval "$translated_cmd"
done

