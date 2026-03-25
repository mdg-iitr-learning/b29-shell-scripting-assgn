#!/bin/bash
if [[ $1 == d ]]; then
  for file in ~/Downloads/*; do
    if [[ -d "$file" ]]; then
      continue
    fi
    if [[ $file == *.jpeg || $file == *.png ]]; then
      echo "moved $file to Images"
    elif [[ $file == *.mp4 || $file == *.mkv ]]; then
      echo "moved $file to Videos"
    elif [[ $file == *.pdf || $file == *.txt ]]; then
      echo "moved $file to Docs"
    else
      echo "moved $file to Others"
    fi
  done
  exit
fi
mkdir -p ~/Downloads/Images ~/Downloads/Docs ~/Downloads/Videos ~/Downloads/Others

for file in /home/weaver/Downloads/*; do
  if [[ -d "$file" ]]; then
    continue
  fi
  if [[ $file == *.jpeg || $file == *.png ]]; then
    mv --backup=t "$file" /home/weaver/Downloads/Images/
    echo "moved $file to Images"
  elif [[ $file == *.mp4 || $file == *.mkv ]]; then
    mv --backup=t "$file" /home/weaver/Downloads/Videos/
    echo "moved $file to Videos"
  elif [[ $file == *.pdf || $file == *.txt ]]; then
    mv --backup=t "$file" ~/Downloads/Docs/
    echo "moved $file to Docs"
  else
    mv --backup=t "$file" ~/Downloads/Others/
    echo "moved" $file to Others
  fi
done
