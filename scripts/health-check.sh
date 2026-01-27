#!/bin/bash
# scripts/health-check.sh

# Check if nginx is running
if ! pgrep -x "nginx" > /dev/null; then
    echo "Nginx is not running"
    exit 1
fi

# Check if nginx can respond
if curl -f http://localhost/health > /dev/null 2>&1; then
    echo "Nginx is healthy"
    exit 0
else
    echo "Nginx health check failed"
    exit 1
fi