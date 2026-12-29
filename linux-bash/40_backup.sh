#!/bin/bash

<< comment
Script to make a backup with 3 days of rotation

Usage:
./backup.sh <source path> <backup path>
comment

display_usage() {
	echo "Usage: ./backup.sh <source path> <destination path for backup>"
}

if [ $# -eq 0 ]; then
	display_usage
fi

source_dir=$1
backup_dir=$2
timestamp=$(date '+%Y-%m-%d-%H-%M-%S')

create_backup() {
	zip -r "${backup_dir}/backup_$timestamp.zip" "${source_dir}" > /dev/null

	if [ $? -eq 0 ]; then
		echo "Backup completed at ${timestamp}"
	fi
}

# Function to perform rotation

perform_rotation() {
	backups=($(ls -t "${backup_dir}/backup_"*.zip 2>/dev/null))

	if [[ "${#backups[@]}" -gt 3 ]]; then
		echo "Performing rotation for 3 days"

		backups_to_remove=("${backups[@]:3}")

		for backup in "${backups_to_remove[@]}";
		do
			rm -f ${backup}
		done
	fi
}

create_backup
perform_rotation


