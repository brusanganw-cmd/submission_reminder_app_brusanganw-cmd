#!/bin/bash
# Startup script for the submission reminder app
echo "=========================================="
echo " Welcome to the Submission Reminder App "
echo "=========================================="

# Run the main reminder script
dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$dir"
bash "$dir/app/reminder.sh"
