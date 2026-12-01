#! /bin/bash

# setup
cp ./.bash_profile ~/.bash_profile
mkdir ~/scripts
cp ./add-ssh.sh ~/scripts/

# Homebrew
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
# Recognise homebrew in this shell. (`exec bash -l` would replace this script's
# shell and silently stop everything below from running.)
eval "$(/opt/homebrew/bin/brew shellenv)"

# wget
brew install wget

# Mamba / Miniforge. potentially change the OSX version
wget https://github.com/conda-forge/miniforge/releases/latest/download/Miniforge3-MacOSX-arm64.sh -O ~/miniforge-script.sh
bash ~/miniforge-script.sh
rm ~/miniforge-script.sh
echo -e "auto_activate_base: false\nchannels:\n  - conda-forge\nchannel_priority: true" > .condarc
mamba init

# Git prompt
# curl -Ls https://raw.githubusercontent.com/git/git/master/contrib/completion/git-prompt.sh > ~/.bash-git-prompt.sh
# echo '# Git bash\n. ~/.bash-git-prompt/gitprompt.sh' >> ~/.bash_profile
brew install bash-git-prompt

# Git completion
brew install git bash-completion

# Java
brew install java11

# Spark
# Find the right version needed here: https://archive.apache.org/dist/spark/
export SPARK_VERSION=4.0.0
export HADOOP_VERSION=3
export SPARK_DIR=~/.spark/$SPARK_VERSION
mkdir -p $SPARK_DIR
wget https://archive.apache.org/dist/spark/spark-$SPARK_VERSION/spark-$SPARK_VERSION-bin-hadoop$HADOOP_VERSION.tgz -O $SPARK_DIR/spark.tgz
tar -xzf $SPARK_DIR/spark.tgz -C $SPARK_DIR
rm $SPARK_DIR/spark.tgz

# uv (fast Python package manager; https://docs.astral.sh/uv/)
brew install uv

# Visual Studio Code
brew install --cask visual-studio-code

# Docker (Docker Desktop for macOS)
brew install --cask docker-desktop
# NOTE: open Docker Desktop once to finish setup (it needs admin access to install
# its privileged helper) before the 'docker' CLI can talk to the daemon, e.g.:
#   open -a Docker

# Podman (optional, drop-in alternative to Docker; https://podman.io/)
brew install podman
# On macOS, Podman runs containers inside a local VM; create and start it.
# (Skip these two lines if a Podman machine already exists.)
podman machine init
podman machine start

# Azure cli & Databricks
brew install azure-cli
brew tap databricks/tap
brew trust databricks/tap
brew install databricks

# OpenCode (https://opencode.ai)
brew tap anomalyco/tap
brew trust anomalyco/tap
brew install anomalyco/tap/opencode-v2

# peon-ping (Warcraft III voice notifications; https://github.com/PeonPing/peon-ping)
brew tap PeonPing/tap
brew trust PeonPing/tap
brew install PeonPing/tap/peon-ping
# peon-ping-setup auto-detects OpenCode; it needs ~/.config/opencode to exist
mkdir -p "${XDG_CONFIG_HOME:-$HOME/.config}/opencode"
peon-ping-setup
# Use the peasant sound pack
peon packs use peasant