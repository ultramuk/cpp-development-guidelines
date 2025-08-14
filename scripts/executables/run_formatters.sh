#!/bin/sh

# ==============================================================================
#
# run_formatters.sh
#
# Description:
#   This script runs Prettier and markdownlint on all Markdown files in the
#   project. It reports any changes made by the formatters and provides a
#   summary of the results.
#
# Usage:
#   ./run_formatters.sh
#
# ==============================================================================

# --- Configuration and Setup ---

# Exit immediately if a command exits with a non-zero status.
set -e

# ANSI Color Codes for readable output.
COLOR_RESET='\033[0m'
COLOR_GREEN='\033[32m'
COLOR_YELLOW='\033[33m'
COLOR_CYAN='\033[36m'
COLOR_GRAY='\033[90m'

# --- Dependency Validation ---

for cmd in git prettier markdownlint; do
  if ! command -v "$cmd" >/dev/null; then
    printf "Error: Required command '%s' is not installed.\n" "$cmd" >&2
    printf "Please run the appropriate installation script from scripts/install/os/\n" >&2
    exit 1
  fi
done

# --- Main Logic ---

main() {
  # Get the project root directory, regardless of where the script is run from.
  PROJECT_ROOT=$(git rev-parse --show-toplevel)
  cd "$PROJECT_ROOT"

  printf "%bRunning Markdown formatters in: %s%b\n" "$COLOR_CYAN" "$PROJECT_ROOT" "$COLOR_RESET"

  # Find all markdown files, excluding those in .git or node_modules.
  FILES_TO_CHECK=$(find . -name "*.md" -not -path "./.git/*" -not -path "./node_modules/*")

  if [ -z "$FILES_TO_CHECK" ]; then
    printf "No Markdown files to check. Exiting.\n"
    exit 0
  fi

  # Stage all current changes to isolate the formatter's changes.
  git add .

  # Run formatters.
  printf "\n%b--- Running Prettier ---%b\n" "$COLOR_GRAY" "$COLOR_RESET"
  echo "$FILES_TO_CHECK" | xargs prettier --write --log-level warn

  printf "\n%b--- Running markdownlint ---%b\n" "$COLOR_GRAY" "$COLOR_RESET"
  echo "$FILES_TO_CHECK" | xargs markdownlint --config .markdownlint.jsonc --fix

  local modified_files=""
  local modified_count=0
  local total_count=0

  for file in $FILES_TO_CHECK; do
    total_count=$((total_count + 1))
    if ! git diff --quiet -- "$file"; then
      modified_count=$((modified_count + 1))
      modified_files="${modified_files}\n  - ${file}"
    fi
  done

  print_summary "$total_count" "$modified_count" "$modified_files"

  # Restore the git index to its original state.
  printf "\n%bRestoring git index...%b\n" "$COLOR_GRAY" "$COLOR_RESET"
  git reset >/dev/null
}

# --- Helper Functions ---

print_summary() {
  local total_count=$1
  local modified_count=$2
  local modified_files=$3

  printf "\n%b=====================================%b\n" "$COLOR_GREEN" "$COLOR_RESET"
  printf "%b      Markdown Formatting Summary    %b\n" "$COLOR_GREEN" "$COLOR_RESET"
  printf "%b=====================================%b\n" "$COLOR_GREEN" "$COLOR_RESET"
  printf " Total files checked: %s\n" "$total_count"
  printf " Files auto-formatted: %s\n" "$modified_count"

  if [ "$modified_count" -gt 0 ]; then
    printf " Modified files list:\n"
    printf "%b%b%b\n" "$COLOR_YELLOW" "$modified_files" "$COLOR_RESET"
    printf "\n%bNOTE: Formatting changes have been applied. Please review and commit them.%b\n" "$COLOR_YELLOW" "$COLOR_RESET"
  else
    printf "%bAll files are correctly formatted!%b\n" "$COLOR_GREEN" "$COLOR_RESET"
  fi
  printf "%b=====================================%b\n\n" "$COLOR_GREEN" "$COLOR_RESET"
}

# --- Script Execution ---

main
