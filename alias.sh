# Vim 
alias vim="nvim"
alias v="nvim" 

#Tmux
alias t="bash ~/.scripts/tmux_switch_interactive.sh"
alias tn="bash ~/.scripts/tmux_create.sh"
alias td="tmux detach"
alias tk="bash ~/.scripts/tmux_kill_interactive.sh"

# Git
alias g="git"
alias gs="git status"
alias gc="git add . && git commit -m"
alias gsw="~/.scripts/git_switch_interactive.sh"
alias gl="git log --graph --pretty=format:'%Cred%h%Creset -%C(yellow)%d%Creset %s %Cgreen(%cr)%Creset' --abbrev-commit --date=relative"
alias gb="git for-each-ref --sort=committerdate refs/heads/ --format='%(committerdate:short) %(refname:short)'"
alias gd="git diff"
alias gaa="git add ."
alias gr="git restore ."
alias yank="git pull"
alias yeet="git push"
alias yeet-hard="git push --force-with-lease"
alias lg="lazygit"

# Apps
# Use bat instead of cat
alias cat="batcat"
alias oc="opencode"

# Utils
# Source zshrc
alias zsrc="source ~/.zshrc"
# Search with fzf and open in nvim
alias ff="fd --type f --hidden --exclude .git | fzf --preview 'bat --color=always {1}' | xargs nvim"
# Print Markdown with cat & glow
alias md="bash ~/.scripts/md.sh"

