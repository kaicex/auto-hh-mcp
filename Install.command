#!/bin/zsh
export PATH="$PATH:/opt/homebrew/bin:/usr/local/bin:$HOME/.local/bin:$HOME/.nvm/current/bin"
cd -- "$(dirname "$0")" || exit 1
if ! node -e 'process.exit(Number(process.versions.node.split(".")[0])>=22?0:1)' 2>/dev/null; then
  echo 'Установите Node.js 22 или новее с https://nodejs.org и снова откройте Install.command.'
else
  echo 'Auto-HH · установка для найденных Claude Code, Codex и Claude Desktop'
  echo 'Закройте Claude Desktop перед установкой.'
  read -r 'answer?Подключить Auto-HH? [д/н] '
  if [[ "$answer" == [дДyY] ]]; then
    node auto-hh.cjs --install
    node auto-hh.cjs --desktop
  fi
fi
read -r 'doneKey?Нажмите Enter, чтобы закрыть окно.'
