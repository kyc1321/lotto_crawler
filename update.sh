#!/bin/bash

cd /home/pi/dev/lotto_crawler

LAST_NO=$(tail -n 1 lotto_results.csv | cut -d',' -f1)
NEXT_NO=$((LAST_NO + 1))

echo "REQUEST $NEXT_NO.."

python crawler.py --start $LAST_NO >> crawler.log 2>&1

git add .
git commit -m "added this week $NEXT_NO data."
git push

