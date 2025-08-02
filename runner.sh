#!/bin/bash
FOLDER=$1
#echo "Running scripts in /scripts/$FOLDER"
for script in $FOLDER/*; do
  echo "Running script: $script"
  [ -x "$script" ] && "$script" "$FOLDER"
done