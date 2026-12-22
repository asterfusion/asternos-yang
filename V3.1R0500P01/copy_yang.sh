#!/bin/bash

set -euo pipefail


declare -A TYPE_DIRS_MAP

TYPE_DIRS_MAP[asternos]="asternos:ietf"

if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <type>" >&2
    echo "Supported type: ${!TYPE_DIRS_MAP[@]}" >&2
    echo "Example: $0 asternos" >&2
    exit 1
fi

type_name="$1"

if [[ -z "${TYPE_DIRS_MAP[$type_name]+x}" ]]; then
    echo "Error: unsupported type '$type_name'" >&2
    echo "Supported type: ${!TYPE_DIRS_MAP[@]}" >&2
    exit 1
fi

dest_dir="yang"
mkdir -p "$dest_dir"

dir_list="${TYPE_DIRS_MAP[$type_name]}"
while IFS= read -r -d ':' src_path; do
    [[ -z "$src_path" ]] && continue
    #src_path="$(echo "$src_path" | xargs)"  # 去除首尾空格

    if [[ ! -e "$src_path" ]]; then
        continue
    fi

    cp -rL "$src_path" "$dest_dir/" || {
        exit 1
    }
done <<< "$dir_list:"

echo -e "\nAll YANG files for '$type_name' has been copyed to ./$dest_dir/"
