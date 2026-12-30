#!/bin/bash
if systemctl is-active --quiet nginx; then
  echo "nginx is UP"
else
  echo "nginx is DOWN"
fi
