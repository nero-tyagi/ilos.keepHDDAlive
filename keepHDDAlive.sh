#!/bin/bash

echo "Current date & time: $(date)"

# Maintaining logs __________________________________________________________________

outFilePath="/Users/nerotyagi/Library/Logs/com.ilos.keepHDDAlive/keepHDDAlive.out"
errFilePath="/Users/nerotyagi/Library/Logs/com.ilos.keepHDDAlive/keepHDDAlive.err"

outFileSize=$(stat -f%z "$outFilePath" | awk '{printf int($1/1024)}')
errFileSize=$(stat -f%z "$errFilePath" | awk '{printf int($1/1024)}')

if (( outFileSize > 1180 )); then # about 30 days of logs
    rm "$outFilePath"
    echo "Deleted old output logs."
fi

if (( errFileSize > 1180 )); then # about 30 days of logs IF as many errors as outputs (should not be the case). Otherwise, could be years and years of logs.
    rm "$errFilePath"
    echo "Deleted old error logs."
fi

# ___________________________________________________________________________________

volumes=("volume1" "volume2")

for path in /Volumes/*; do
   [[ -e "$path" ]] # && printf '<%s>\n' "${path##*/}"
   name=${path##*/}

   for wanted in "${volumes[@]}"; do
       if [[ "$name" == "$wanted" ]]; then
           echo "Found: $name at $path"
           touch "$path/keepalive.tmp"
           echo "Temp file created."
           echo "keepalive" >> "$path/keepalive.tmp"
           rm "$path/keepalive.tmp"
           echo "Temp file removed."
       fi
   done
done

echo -e
