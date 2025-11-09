#!/bin/bash

# --- maintenance_suite.sh ---
# Objective: Combine scripts into a maintenance suite with a menu
# and include error handling.

# Get the directory where this script is located
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )"

# Define script paths
BACKUP_SCRIPT="$SCRIPT_DIR/backup.sh"
CLEANUP_SCRIPT="$SCRIPT_DIR/cleanup.sh"
MONITOR_SCRIPT="$SCRIPT_DIR/log_monitor.sh"

# Function to check if a script exists and is executable
check_script() {
  if [ ! -f "$1" ]; then
    echo "ERROR: Script not found: $1" >&2
    return 1
  fi
  if [ ! -x "$1" ]; then
    echo "ERROR: Script is not executable: $1" >&2
    echo "Please run: chmod +x $1" >&2
    return 1
  fi
  return 0
}

# Main menu loop
while true; do
  clear
  echo ""
  echo "======================================"
  echo "  System Maintenance Suite (macOS) "
  echo "======================================"
  echo "1. Run System Backup (Documents -> ~/backups)"
  echo "2. Run Homebrew Update and Cleanup"
  echo "3. Run System Log Monitor"
  echo "4. Exit"
  echo "--------------------------------------"
  read -p "Enter your choice [1-4]: " choice

  case $choice in
    1)
      echo "--- Running Backup Script ---"
      if check_script "$BACKUP_SCRIPT"; then
        "$BACKUP_SCRIPT"
      fi
      echo "-------------------------------"
      ;;
    2)
      echo "--- Running Cleanup Script ---"
      if check_script "$CLEANUP_SCRIPT"; then
        "$CLEANUP_SCRIPT"
      fi
      echo "------------------------------"
      ;;
    3)
      echo "--- Running Log Monitor Script ---"
      if check_script "$MONITOR_SCRIPT"; then
        "$MONITOR_SCRIPT"
      fi
      echo "----------------------------------"
      ;;
    4)
      echo "Exiting."
      break
      ;;
    *)
      echo "Invalid choice. Please enter a number between 1 and 4."
      ;;
  esac
  echo "Press [Enter] to return to the menu..."
  read
done