#!/bin/bash

SOURCE_DIR="/var/log/myapp/archive"
DEST="user@1.2.3.4:/backup/myapp/"

cd "$SOURCE_DIR" || exit 1

# Transfer all files except the latest three
ls -1t *.zip | tail -n +4 | rsync -av --files-from=- ./ "$DEST"

# Remove transferred files
ls -1t *.zip | tail -n +4 | xargs -r rm --
