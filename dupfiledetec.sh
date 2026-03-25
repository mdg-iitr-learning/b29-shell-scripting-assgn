#!/usr/bin/env bash

TARGET_DIR='.'
CHECK_SUM=0
DELETE_DUP=0

while [[ "$#" -gt 0 ]]; do
  case $1 in
  --checksum)
    CHECK_SUM=1
    shift
    ;;
  --delete)
    DELETE_DUP=1
    shift
    ;;
  *)
    TARGET_DIR="$1"
    shift
    ;;
  esac
done

if [ ! -d "$TARGET_DIR" ]; then
  echo "Error: '$TARGET_DIR' does not exist "
  exit 1
fi

echo "Scanning directory: $TARGET_DIR"

if [ "$CHECK_SUM" -eq 1 ]; then
  echo "detecting duplicate files by file content"

  TMP_FILE=$(mktemp)

  find "$TARGET_DIR" -type f -exec md5sum {} + >"$TMP_FILE"

  awk '{print $1}' "$TMP_FILE" | sort | uniq -d >"${TMP_FILE}_hashes"

  if [ -s "${TMP_FILE}_hashes" ]; then
    while read -r hash; do
      echo "Duplicate Content (Checksum: $hash):"
      mapfile -t files < <(awk -v h="$hash" '$1 == h { $1=""; sub(/^[ \t]+/, ""); print $0 }' "$TMP_FILE")

      for file in "${files[@]}"; do
        echo "  - $file"
      done

      if [ "$DELETE_DUP" -eq 1 ]; then
        for ((i = 1; i < ${#files[@]}; i++)); do
          read -p "Delete duplicate '${files[i]}'? (y/n): " ans
          if [[ "$ans" =~ ^[Yy]$ ]]; then
            rm "${files[i]}"
            echo "  [Deleted] ${files[i]}"
          fi
        done
      fi
    done <"${TMP_FILE}_hashes"
  fi
  rm -f "$TMP_FILE" "${TMP_FILE}_hashes"

else
  echo "detecting duplicate files by filename"

  TMP_FILE=$(mktemp)

  find "$TARGET_DIR" -type f >"$TMP_FILE"

  awk -F/ '{print $NF}' "$TMP_FILE" | sort | uniq -d >"${TMP_FILE}_names"

  if [ -s "${TMP_FILE}_names" ]; then
    while read -r filename; do
      echo "Duplicate Filename: $filename"

      mapfile -t files < <(awk -F/ -v name="$filename" '$NF == name {print $0}' "$TMP_FILE")

      for file in "${files[@]}"; do
        echo "  - $file"
      done

      if [ "$DELETE_DUP" -eq 1 ]; then
        for ((i = 1; i < ${#files[@]}; i++)); do
          read -p "Delete duplicate '${files[i]}'? (y/n): " ans
          if [[ "$ans" =~ ^[Yy]$ ]]; then
            rm "${files[i]}"
            echo "  [Deleted] ${files[i]}"
          fi
        done
      fi
    done <"${TMP_FILE}_names"
  fi
  rm -f "$TMP_FILE" "${TMP_FILE}_names"
fi
