# Define the colors using the %{...%} syntax for consistency
# This assumes your terminal supports standard ANSI escape codes for colors
local GREEN="%{$fg[green]%}"
local BOLD_GREEN="%{$fg_bold[green]%}"
local BLUE="%{$fg[blue]%}"
local BOLD_BLUE="%{$fg_bold[blue]%}"
local CYAN="%{$fg[cyan]%}"
local RED="%{$fg[red]%}"
local BOLD_RED="%{$fg_bold[red]%}"
local YELLOW="%{$fg[yellow]%}"
local RESET_COLOR="%{$reset_color%}"

# PROMPT for the first line (information line)
PROMPT="${GREEN}┌──(${BOLD_BLUE}%n${RESET_COLOR}@${BOLD_BLUE}%m${GREEN})-[${CYAN}%~${GREEN}]"
PROMPT+='$(git_prompt_info)' # Keep your Git info here

# Add the newline character
PROMPT+=$'\n'

# PROMPT for the second line (conditional arrow and input start)
PROMPT="${PROMPT}${GREEN}└─${RESET_COLOR}" # Start of the second line, with green L-shape and color reset
PROMPT+="%(?:${BOLD_GREEN}%1{➜%} :${BOLD_RED}%1{➜%} ) " # Conditional arrow, bold green for success, bold red for failure
PROMPT+="${RESET_COLOR}" # Reset color AFTER the arrow and space

# Git 
ZSH_THEME_GIT_PROMPT_PREFIX="${BOLD_BLUE}git:(${RED}"
ZSH_THEME_GIT_PROMPT_SUFFIX="${RESET_COLOR} "
ZSH_THEME_GIT_PROMPT_DIRTY="${BOLD_BLUE}) ${YELLOW}%1{✗%}"
ZSH_THEME_GIT_PROMPT_CLEAN="${BOLD_BLUE})"
