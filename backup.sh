#!/bin/bash

file_dir="/Users/sathishramesh/devops-learning"
backup_folder="$file_dir/backup"

echo "===Starting backup process==="
time=$(date +'%Y-%m-%d')

mkdir -p $backup_folder/backup_$time
backup_dir="$backup_folder/backup_$time"
echo "Backup directory has been created"

count=0
for file in $file_dir/*.log; do
	if [ -f $file ]; then
		cp $file $backup_dir
		count=$((count+1))
	fi
done

echo "$count files has been copied to $backup_dir"
echo "===Backup process completed==="


