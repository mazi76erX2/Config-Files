# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH

# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time oh-my-zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
# ZSH_THEME="agnoster"
ZSH_THEME="powerlevel10k/powerlevel10k"

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment the following line to disable bi-weekly auto-update checks.
# DISABLE_AUTO_UPDATE="true"

# Uncomment the following line to automatically update without prompting.
# DISABLE_UPDATE_PROMPT="true"

# Uncomment the following line to change how often to auto-update (in days).
# export UPDATE_ZSH_DAYS=13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# Caution: this setting can cause issues with multiline prompts (zsh 5.7.1 and newer seem to work)
# See https://github.com/ohmyzsh/ohmyzsh/issues/5765
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(
    git zsh-autosuggestions zsh-syntax-highlighting autopep8 docker docker-compose 
    doctl history httpie pep8 pip postgres python npm 
    heroku react-native vscode sudo aws azure gcloud poetry
)

# Platform-specific plugins: only load where they apply, so macOS startup
# stays lean while Linux machines (VPS, WSL) keep their tooling.
[[ "$OSTYPE" == linux* ]] && plugins+=(ubuntu systemd)
[[ -d "$HOME/.nvm" ]] && plugins+=(nvm)

# Startup-speed settings: no auto-update check (runs git on every shell), and
# skip the compinit security audit (compaudit scans every fpath entry, ~0.3s).
zstyle ':omz:update' mode disabled
ZSH_DISABLE_COMPFIX=true

source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
export LANG=en_US.UTF-8
# export $(dbus-launch)
# export LIBGL_ALWAYS_INDIRECT=1

# export WSL_HOST=$(tail -1 /etc/resolv.conf | cut -d' ' -f2)
# export DISPLAY=$WSL_HOST:0

# export ADB_SERVER_SOCKET=tcp:$WSL_HOST:5037

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='mvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch x86_64"

# Set personal aliases, overriding those provided by oh-my-zsh libs,
# plugins, and themes. Aliases can be placed here, though oh-my-zsh
# users are encouraged to define aliases within the ZSH_CUSTOM folder.
# For a full list of active aliases, run `alias`.
#
# Example aliases
alias zshconfig="code ~/.zshrc"
alias psql="psql postgres"
alias restart="source ~/.zshrc"
alias ohmyzsh="code ~/.oh-my-zsh"
alias python="python3"
alias gs="git status"
alias pip="pip3"
# `code` -> VS Code via /usr/local/bin/code symlink
alias kill_front="kill -9 $(lsof -t -i:3000)"
alias kill_back="kill -9 $(lsof -t -i:8080)"

# Docker aliases, defined unconditionally.
# Do NOT gate this on `docker info`: it talks to the daemon, and when Docker
# Desktop is wedged it blocks forever, freezing every new shell at startup.
# Aliases are just text; they cost nothing when Docker isn't running.
alias ddelte='docker system prune -a --volumes'
alias dstop='docker stop $(docker ps -a -q)'
alias dremove='docker rm $(docker ps -a -q)'
alias dimages='docker rmi $(docker images -q)'
alias dcontiners='docker rm -vf $(docker ps -aq)' # Note: 'dcontiners' seems like a typo, maybe 'dcontainers'?


# export NVM_DIR="/home/xolani/.nvm"
# [ -s "/nvm.sh" ] && \. "/nvm.sh"
# [ -s "/bash_completion" ] && \. "/bash_completion"


# bun completions
[ -s "/Users/mazi/.bun/_bun" ] && source "/Users/mazi/.bun/_bun"
export PATH="/opt/homebrew/bin:$PATH"
# mise: use shims instead of `mise activate` (the activate hook costs ~0.66s on
# every shell start; shims cost nothing until a managed tool is actually run).
export PATH="$HOME/.local/share/mise/shims:$PATH"

# uv-managed Python shims (python/python3 here => current default, e.g. 3.15)
export PATH="$HOME/.local/bin:$PATH"

export PATH="/Applications/Postgres.app/Contents/Versions/latest/bin:$PATH"


export PATH="/Users/mazi/.bun/bin:$PATH"
# Added by Antigravity
export PATH="/Users/mazi/.antigravity/antigravity/bin:$PATH"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"


# Added by codebase-memory-mcp install
export PATH="/Users/mazi/.local/bin:$PATH"

alias reset_downie="defaults delete com.charliemonroe.Downie-4 && rm -rf ~/Library/Application\ Support/Downie"
alias reset_downie_v2='pkill -x Downie; defaults delete com.charliemonroe.Downie-4 2>/dev/null; rm -rf ~/Library/Application\ Support/Downie ~/Library/Caches/com.charliemonroe.Downie-4'

# Added by the Postman CLI installer
# (commented out: /usr/local/bin is already on PATH via /etc/paths, and
#  prepending it here shadowed uv-managed Python shims in ~/.local/bin)
# export PATH='/usr/local/bin':"$PATH"
export PATH="$HOME/bin:$PATH"

# Added by CMX
if [ -d "$HOME/.bun/install/global/node_modules/@compressius/cmx/platform" ] ; then
    PATH="$HOME/.bun/install/global/node_modules/@compressius/cmx/platform:$PATH"
fi

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# quick static site server
alias run_site='python3 -m http.server 8080'
alias runalgo='~/Documents/Dev/algo-clone/run.sh'

# kill dev servers + LGTM observability ports
alias killdevports='for p in 3000 3001 8080 3002 3100 3200 4317 8081 9090 9093; do pids=$(lsof -tiTCP:$p -sTCP:LISTEN 2>/dev/null); if [ -n "$pids" ]; then kill $pids 2>/dev/null; echo "killed port $p: $pids"; else echo "port $p: clear"; fi; done'

# TypeClone (Django Bolt typing trainer, port 8002)
typeclone() {
  if lsof -iTCP:8002 -sTCP:LISTEN >/dev/null 2>&1; then
    echo "TypeClone already running: http://127.0.0.1:8002"
    return 0
  fi
  cd ~/Documents/Dev/type-clone && uv run python manage.py runbolt --dev --port 8002
}
# LinkedIn feed watcher: start after restart
alias liwatcher='(cd /Users/mazi/Documents/linkedin-feed-watcher && nohup .venv/bin/python -u watcher.py run >> data/watcher.log 2>&1 &)'

# browse
export PATH='/Users/mazi/.local/bin':"$PATH"

# LinkedIn feed watcher: short commands (added 2026-12-16)
# lfw r|o|s|l|d|p|ia|ua|ts|lg  = run/once/status/links/drafts/prune/install-agent/uninstall-agent/test-score/login
alias lfw='cd /Users/mazi/Documents/linkedin-feed-watcher && .venv/bin/python watcher.py'

# Disable T3 Code telemetry (added 2026-12-16)
export T3CODE_TELEMETRY_ENABLED=false
export DO_NOT_TRACK=1

# Gmail SMTP for linkedin-feed-watcher: credentials are set locally, not committed
