#!/bin/bash

# Script to move greater size files to archive folder

# Variables
TARGET_DIR="/home/mudassar/DevOps"
ARCHIVE_DIR="$TARGET_DIR/archive"
DEPTH=1
DRY_RUN=0    # 0 = archive files, 1 = dry run (print only)
CREATED_ARCHIVE=0
FOUND_ANY=0

# Check directory exist or not
if [[ ! -d "$TARGET_DIR" ]]
then
	echo "Directory does not exist: $TARGET_DIR" >&2
	exit 1
fi

# Create directory if not exist
while IFS= read -r -d '' file;
do
	if [[ "$CREATED_ARCHIVE" -eq 0 && DRY_RUN -eq 0 ]]
then
	mkdir -p "$ARCHIVE_DIR"
	CREATED_ARCHIVE=1
fi

# Find the list of files larger than 10MB
if [[ $DRY_RUN -eq 1 ]]
then
	echo "[$(date '+%Y-%m-%d %H:%M:%S')] DRY_RUN: would archive $file ==> $ARCHIVE_DIR"
else
	# Move files to 'Archive Directory'
	echo "[$(date '+%Y-%m-%d %H:%M:%S')] archiving $file ==> $ARCHIVE_DIR"
	gzip -f "$file"
	mv -f "${file}.gz" "$ARCHIVE_DIR/"
	fi
done < <(find "$TARGET_DIR" -maxdepth "$DEPTH" -path "$ARCHIVE_DIR" -prune -o -type f -size +10M -print0)	

# Print when there is no files larger than 10M
if [[ "$FOUND_ANY" -eq 0 ]]
then
	echo "No files larger than 10M found in $TARGET_DIR"
fi
