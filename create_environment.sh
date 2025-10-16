#!/bin/bash                                                                 
read -p "Enter your name: " name                                            
main_dir="Submission_reminder_${name}"                                     
mkdir -p "$main_dir"/{app,modules,config,assets}
cat <<'EOF' > "$main_dir/app/reminder.sh"
#!/bin/bash
# Source environment variables and helper functions
source ./config/config.env
source ./modules/functions.sh

# Path to the submissions file
submissions_file="./assets/submissions.txt"

# Print remaining time and run the reminder function
echo "Assignment: $ASSIGNMENT"
echo "Days remaining to submit: $DAYS_REMAINING days"
echo "--------------------------------------------"
check_submissions $submissions_file
EOF
cat <<'EOF' > "$main_dir/modules/functions.sh"
#!/bin/bash
# Function to read submissions file and output students who have not submitted
function check_submissions {
    local submissions_file=$1
    echo "Checking submissions in $submissions_file"

    # Skip the header and iterate through the lines
    while IFS=, read -r student assignment status; do
        # Remove leading and trailing whitespace
        student=$(echo "$student" | xargs)
        assignment=$(echo "$assignment" | xargs)
        status=$(echo "$status" | xargs) # Check if assignment matches and status is 'not submitted'
        if [[ "$assignment" == "$ASSIGNMENT" && "$status" == "not submitted" ]]; then
            echo "Reminder: $student has not submitted the $ASSIGNMENT assignment!"
        fi
    done < <(tail -n +2 "$submissions_file") # Skip the header
}
EOF


cat <<EOF > "$main_dir/config/config.env"
# This is the config file
ASSIGNMENT="Shell Navigation"
DAYS_REMAINING=2
EOF

cat <<EOF > "$main_dir/assets/submissions.txt"
student, assignment, submission status
Chinemerem, Shell Navigation, not submitted
Chiagoziem, Git, submitted
Divine, Shell Navigation, not submitted
Anissa, Shell Basics, submitted
Bertrand, Shell Navigation, not submitted
Ange, Shell Navigation, submitted
Cindy, Git, not submitted
Lygie, Shell Navigation, not submitted
Stella, Shell Basics, not submitted
Esther, Git, submitted
EOF

cat <<'EOF' > "$main_dir/startup.sh"
#!/bin/bash
# Startup script for the submission reminder app
echo "=========================================="
echo " Welcome to the Submission Reminder App "
echo "=========================================="

# Run the main reminder script
cd ./app
bash ./reminder.sh
EOF

find "$main_dir" -type f -name "*.sh" -exec chmod +x {} \;

echo ""
echo "Environment setup complete!"