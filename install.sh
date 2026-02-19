#!/usr/bin/env bash
set -e

# se zsh não existir no container, instala
if ! command -v zsh >/dev/null 2>&1; then
  sudo apt-get update && sudo apt-get install -y zsh
fi

if ! command -v ntl >/dev/null 2>&1; then
  npm i -g ntl
fi

mkdir -p ~/.vscode-server/data/Machine
cat > ~/.vscode-server/data/Machine/settings.json <<'EOF'
{
  "terminal.integrated.profiles.linux": {
    "zsh": { "path": "/usr/bin/zsh" }
  },
  "terminal.integrated.defaultProfile.linux": "zsh"
}
EOF
