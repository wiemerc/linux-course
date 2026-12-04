#!/bin/bash
if [[ $# != 1 ]]; then
    printf "Usage: %s <directory>\n" $0
    exit 1
fi
cd $1
printf "\x1b[1m%-30s | %10s | %16s\x1b[0m\n" "Name" "# of files" "disk space used"
printf -- "------------------------------ | ---------- | ----------------\n"
for entry in *; do
    if [[ -d $entry ]]; then
        num_files=$(find $entry -type f | wc -l)
        used_space=$(du -hs $entry | cut -f1)
        printf "%-30s | %10d | %16s\n" $entry $num_files $used_space
    fi
done
