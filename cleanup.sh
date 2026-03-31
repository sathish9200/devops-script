#!/bin/bash

log_dir="/Users/sathishramesh/devops-learning/backup/backup_2026-03-30"

echo "===Cleanup started==="

if [ ! -d $log_dir ]; then
	echo "No directory found"
	exit 1
fi

old_files_count=$(find "$log_dir" -name "*.log" -type f -mtime +1 | wc -l)

if [ $old_files_count -gt 0 ]; then
	find "$log_dir" -name "*.log" -type f -mtime +1 -delete
	echo "Deleted $old_files_count files in $log_dir"
else
	echo "No old files has been found."
fi

echo "===Cleanup completed==="
