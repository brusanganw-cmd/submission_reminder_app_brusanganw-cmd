#!/bin/bash

# Detect the submission_reminder_ directory automatically
main_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [ ! -d "$main_dir" ]; then
    echo "Error: No submission_reminder_<YourName> directory found in current path."
    echo "Make sure you run this script from the directory containing that folder."
    exit 1
fi

config_file="$(find "$main_dir" -type f -path "*/config/config.env" | head -n 1)"

if [ ! -f "$config_file" ]; then
    echo "Error: Config file not found at $config_file"
    exit 1
fi

# Ask user for new assignment name
read -p "Enter the new assignment name: " new_assignment

# Update the ASSIGNMENT line
sed -i "s/^ASSIGNMENT=.*/ASSIGNMENT=\"${new_assignment}\"/" "$config_file"

echo ""
echo "Updated assignment name in config.env"
grep "^ASSIGNMENT" "$config_file"
echo ""

# Optionally run startup.sh
read -p "Do you want to run startup.sh now to test the new assignment? (y/n): " run_choice

if [[ "$run_choice" =~ ^[Yy]$ ]]; then
    startup_script="$(find "$main_dir" -type f -name "startup.sh" | head -n 1)"
    if [ -f "$startup_script" ]; then
        
        echo "Running the reminder app with updated assignment..."
        echo "------------------------------------------------------------"
        bash "$startup_script"
    else
        echo "startup.sh not found at $startup_script"
    fi
else
    echo "Assignment updated successfully. You can run startup.sh manually later."
fi
