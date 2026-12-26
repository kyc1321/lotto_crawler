#!/bin/bash

LAST_NO=$(tail -n 1 lotto_results.csv | cut -d',' -f1)
echo "REQUEST $LAST_NO.."
python /home/pi/dev/lotto_crawler/crawler.py --start $LAST_NO >> /home/pi/dev/lotto_crawler/crawler.log 2>&1
git add .
git commit -m "added this week $LAST_NO data."
git push

