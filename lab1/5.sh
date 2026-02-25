#!/bin/bash

if [[ -f /var/log/anaconda/syslog ]]; then
  cat /var/log/anaconda/syslog > info.log
else
  awk '$2=="INFO"' /var/log/installer/syslog > info.log
fi
