#!/usr/bin/env bash
set -e
create_venv(){
  if  [! -d ".venv"] then
    python3 -m venv .venv
    pip install -r requirements.txt
    echo "😀 Installed all packages 😀"
  fi
}

venv() {
  python3 -m venv .venv
}

echo "⚾️ Entereing in env ⚾️"
create_venv()
venv()
