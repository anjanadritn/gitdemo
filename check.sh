#!/bin/bash

if systemctl is-active --quiet nginx; then
  echo "nginx is UP"
else
  echo "nginx is DOWN"
  echo "Restarting nginx..."

  if sudo systemctl restart nginx && systemctl is-active --quiet nginx; then
    echo "nginx restarted successfully"
  else
    echo "nginx restart FAILED"
  fi
fi
