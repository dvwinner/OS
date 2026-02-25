#!/bin/bash

if [[ -f /var/log/anaconda/X.log ]]; then
  f=/var/log/anaconda/X.log
else
  f=/var/log/installer/X.0.log
fi
grep '(WW)' "$f" | sed 's/(WW)/Warning:/g' > full.log
grep '(II)' "$f" | sed 's/(II)/Information:/g' >> full.log
cat full.log
