#!/bin/bash

echo "Current date & time: $(date)"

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
