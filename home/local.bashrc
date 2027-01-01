# shellcheck shell=bash
# shellcheck disable=SC1090,SC1091

#
# You MAY edit this file to extend the `~/.bashrc` startup script, the
# content of which is managed via the dotfiles repository.
#
# Commands in this script MAY be dependent upon Bash-specific syntax and APIs.
#

# System config ----------------------------------------------------------------

# Set default editor.
#
# EDITOR=nvim
# VISUAL=$EDITOR
# export EDITOR VISUAL

# Use more vivid colors in the terminal.
#
# COLORTERM=truecolor

# Don't put duplicate lines, or lines starting with space, in the history.
#
# HISTCONTROL=ignoreboth

# Append to the history file, don't overwrite it.
#
# shopt -s histappend

# History length.
#
# HISTSIZE=1000
# HISTFILESIZE=2000

# Check the window size after each command and, if necessary,
# update the values of LINES and COLUMNS to fit the contents.
#
# shopt -s checkwinsize

# If set, the pattern "**" used in a pathname expansion context will
# match all files and zero or more directories and subdirectories.
#
# shopt -s globstar

# System utilities -------------------------------------------------------------

# Use lesspipe to make `less` friendlier for non-text input files.
#
# [ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"

# Secrets ----------------------------------------------------------------------

# Keep tokens, API keys, and passwords in a file separate from this one.
# The `local.secrets` file MUST NOT be managed by source control, and its
# mode MUST be 0600.
#
# [ -f ~/local.secrets ] && . ~/local.secrets

# Custom prompts ---------------------------------------------------------------

# Start Oh My Posh and load your preferred prompt theme. Errors are redirected
# to standard error because `oh-my-posh` is an optional dependency, so we don't
# want to assume it is installed. Do this last because, even if oh-my-posh is
# installed, it is not always available in the PATH at startup of a new Bash session.
#
# https://ohmyposh.dev/
#
# eval "$(oh-my-posh init bash --config ~/.prompt-themes/oh-my-posh/ocean.omp.json 2> /dev/null)"

# Alternatively, enable the `git-prompt.sh` file, which adds Git repo
# information to the prompt line. This is configurable.
#
# source ~/.prompt-themes/git-prompt.sh
# export PS1='\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[01;31m\]$(__git_ps1)\[\033[00m\]\$ '
# GIT_PS1_SHOWDIRTYSTATE=1        # * unstaged, + staged
# GIT_PS1_SHOWUNTRACKEDFILES=1    # % untracked files
# GIT_PS1_SHOWUPSTREAM="auto"     # < behind, > ahead, <> diverged, = same commit
# GIT_PS1_SHOWCONFLICTSTATE="yes" # show "|CONFLICT" if conflicts

# Or, for an even simpler prompt:
#
# source ~/.prompt-themes/git-prompt-simple.bash

# GnuPG ------------------------------------------------------------------------

# Set the TTY to use for GnuPG, required for inputting key passphrases. Test
# this works by running the following command to sign a test message. You should
# be prompted for your GPG key's passphrase.
#
# $ echo "test" | gpg --clearsign
#
# export GPG_TTY=$(tty)

# Launch the GPG agent at startup.
#
# gpgconf --launch gpg-agent

# Application runtime environment managers -------------------------------------

# Load nvm at startup.
#
# export NVM_DIR="$HOME/.nvm"
# [ -s "${NVM_DIR}/nvm.sh" ] && \. "${NVM_DIR}/nvm.sh" # Loads NVM
# [ -s "${NVM_DIR}/bash_completion" ] && \. "${NVM_DIR}/bash_completion" # Loads Bash completion for NVM

# Load Jabba at startup.
# export JABBA_VERSION=0.11.2
# [ -s /home/kieran/.jabba/jabba.sh ] && source /home/kieran/.jabba/jabba.sh

# Load phpenv at startup.
# See https://github.com/phpenv/phpenv?tab=readme-ov-file#neckbeard-configuration
#
# export PATH="$HOME/.phpenv/bin:$PATH"
# eval "$(phpenv init -)"

# Docker -----------------------------------------------------------------------

# Pin Docker to the native engine's context.
#
# Docker Desktop hijacks the active context — it flips `currentContext` to
# `desktop-linux` while it is running and resets it to `default` when it stops.
# Tools that follow the active context — notably VS Code's Dev Containers
# extension — then break when Desktop is not running, because they look for
# Docker Desktop's socket instead of the native daemon at /var/run/docker.sock.
#
# Forcing `DOCKER_CONTEXT=default` makes the native engine the daemon every
# time, so devcontainers start whether or not Docker Desktop happens to be
# running.
#
# https://docs.docker.com/engine/manage-resources/contexts/
#
# export DOCKER_CONTEXT=default

# AI tools ---------------------------------------------------------------------

# Configure Claude Code to use Ollama as the default provider, and set
# default model selections.
#
# export ANTHROPIC_BASE_URL=http://localhost:11434
# export ANTHROPIC_AUTH_TOKEN=ollama
# export ANTHROPIC_MODEL=qwen3-coder:30b
# export ANTHROPIC_SMALL_FAST_MODEL=qwen2.5-coder:3b # For fast subtasks.

# Disable Claude Code's memory across all projects and all environments in
# which Claude Code runs (terminal, IDE, etc.). Equivalent to `autoMemoryEnabled`
# in Claude's `settings.json` file.
#
# CLAUDE_CODE_DISABLE_AUTO_MEMORY=1

# Ollama — Stop terminal escape sequences leaking into Ollama's output.
#
# On startup, Ollama asks the terminal for its background color (an OSC 11
# query) but may exit without reading the reply. The terminal driver then
# echoes the unread reply as literal text before the real output, eg.
# `^[]11;rgb:2828/2c2c/3434^[\`.
#
# Setting TERM=dumb tells Ollama that the terminal has no advanced
# capabilities, so it does not send the query. This applies to every
# subcommand. The tradeoff is losing color in `ollama list` and the spinner
# in `ollama run`.
#
# Unlike most of this file, this is active by default, because it works around
# an upstream defect rather than expressing a personal preference. Remove it
# once Ollama is fixed. Harmless when Ollama is not installed.
#
# ollama() { TERM=dumb command ollama "$@"; }

# Pi extensions ----------------------------------------------------------------

# Configure the `command-gate` extension for the Pi coding agent, which checks
# the commands that Pi runs. Restart Pi after changing these variables.
#
# https://github.com/kieranpotts/harness

# Extra programs that Pi can run without asking, in addition to the extension's
# fixed list (`ls`, `cat`, `grep`, etc.). Only the program name is checked, not
# its arguments, so limit this to programs that are mainly used for reading.
#
# export KP_PI_COMMAND_GATE_ALLOWLIST="cmp,comm,date,df,du,git,jq,nl,make,readlink,realpath,rg"

# Paths that commands can't refer to, even with approval. These hold keys and
# credentials. This isn't a sandbox — it checks only the paths named in a command,
# so a recursive search of a parent directory can still read them.
#
# KP_PI_COMMAND_GATE_FENCE="${HOME}/.ssh,${HOME}/.gnupg,${HOME}/local.secrets"
# KP_PI_COMMAND_GATE_FENCE+=",${HOME}/.aws,${HOME}/.azure,${HOME}/.config/gcloud"
# KP_PI_COMMAND_GATE_FENCE+=",${HOME}/.kube,${HOME}/.docker,${HOME}/.config/gh"
# KP_PI_COMMAND_GATE_FENCE+=",${HOME}/.pi/agent/auth.json"
# export KP_PI_COMMAND_GATE_FENCE

# Directory to run all commands in. Best left unset, so that commands run in the
# directory of the current Pi session.
#
# export KP_PI_COMMAND_GATE_CWD="${HOME}/dev"

# Add binaries to path ---------------------------------------------------------

# Load `gitex` Git extensions, if installed.
#
# if [ -d "${HOME}/dev/github/personal/kieranpotts/gitex/default/bin" ] ; then
#   PATH="${PATH}:${HOME}/dev/github/personal/kieranpotts/gitex/default/bin"
# fi

# Globally-installed npm packages, if the prefix has been redirected to a
# user-writable location. Avoids needing root for `npm install --global`.
#
# if [ -d "${HOME}/.npm-global/bin" ] ; then
#   PATH="${HOME}/.npm-global/bin:${PATH}"
# fi

# Binaries installed against specific Node versions.
#
# export PATH="/home/kieran/.nvm/versions/node/v24.11.0/bin:$PATH"

# LM Studio's CLI (`lms`), if installed.
#
# if [ -d "${HOME}/.lmstudio/bin" ] ; then
#   PATH="${PATH}:${HOME}/.lmstudio/bin"
# fi

# OpenCode, if installed. Prepended so it wins over any packaged build.
#
# if [ -d "${HOME}/.opencode/bin" ] ; then
#   PATH="${HOME}/.opencode/bin:${PATH}"
# fi

# Source the Rustup env file to add ~/.cargo/bin to PATH.
#
# [ -s "${HOME}/.cargo/env" ] && . "${HOME}/.cargo/env"

# Other activations ------------------------------------------------------------

# Enable auto-completion for Terraform commands.
#
# complete -C /usr/bin/terraform terraform

# Activate mise.
#
# eval "$(mise activate bash)"

# Startup path -----------------------------------------------------------------

# Change to a specific directory when starting a new terminal session.
#
# cd /c/dev # Git Bash
# cd ~/dev

# Inshellisense ----------------------------------------------------------------

# Inshellisense autostart on Bash start. Guarded on `$TMUX` being unset, so
# inshellisense only initializes in a top-level terminal, never inside a tmux
# pane - nesting inshellisense's pseudo-terminal inside tmux corrupts pane
# rendering.
#
# This block MUST stay at the very end of this file. The init script runs the
# `is` command, so it needs `PATH` to be fully set up first, including the Node
# version manager's `bin` directory. It then exits the outer shell when `is`
# returns, so nothing below this block would run in that shell. If `is` is not
# found, the shell closes immediately.
#
# if [ -z "${TMUX}" ]; then
#   [ -f ~/.local/share/inshellisense/init/bash/init.sh ] && . ~/.local/share/inshellisense/init/bash/init.sh
# fi
