#!/bin/bash

command=$1
filename=$2
newname=$3

mkdir -p logs
log="logs/file_manager.log"

case $command in
  create)
    if [ -e "$filename" ]; then
      echo "File already exists"
    else
      touch "$filename"
      echo "File created"
      echo "$(date): Created $filename" >> $log
    fi
    ;;

  delete)
    if [ -e "$filename" ]; then
      rm "$filename"
      echo "File deleted"
      echo "$(date): Deleted $filename" >> $log
    else
      echo "File not found"
    fi
    ;;

  list)
    ls
    ;;

  rename)
    if [ -e "$filename" ]; then
      mv "$filename" "$newname"
      echo "File renamed"
      echo "$(date): Renamed $filename to $newname" >> $log
    else
      echo "File not found"
    fi
    ;;

  *)
    echo "Usage: create|delete|list|rename filename [newname]"
    ;;
esac
