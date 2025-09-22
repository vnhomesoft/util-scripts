# List folder matching suffix

```sh
#!/bin/sh

# Usage: ./script.sh /path/to/folder _suffix output.txt
WORKDIR="$1"
SUFFIX="$2"
OUTPUT_FILE="$3"

# Clear or create the output file
> "$OUTPUT_FILE"

# Loop through items in the specified directory
for item in "$WORKDIR"/*; do
  if [ -d "$item" ]; then
    basename="$(basename "$item")"
    if [ "${basename##*$SUFFIX}" = "" ]; then
      echo "$basename" >> "$OUTPUT_FILE"
    fi
  fi
done
```

### 🧪 Example usage:
```sh
./script.sh "/home/yourname/projects" "_data" "matched_folders.txt"
```

This will scan `/home/yourname/projects` for folders ending in `_data` and write their names to `matched_folders.txt`.