#!/bin/bash


read -p "Enter Directory Path ( without ' ' ): " inputPath

if [ -d "$inputPath" ]; then

   currentTime=$(date +"%Y-%m-%d_%H-%M")
   backupName="backup_$currentTime"
   backupPath="$PWD"'/'$backupName

   mkdir "$backupName"
   echo "Backup Folder Created, Copying Contents..."

   cp -a "$inputPath" "$backupPath"
   echo "Backup Sucessfull"
   
   compName=$backupName".tar.gz"
   echo "The path for the backup folder is: $backupPath"
   tar -czf "$compName" "$backupName"

else
   echo "$inputPath is not a valid directory "
fi


