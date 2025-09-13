#!/usr/bin/env zsh
# Compliant with [/Users/s-a-c/dotfiles/dot-config/ai/guidelines.md](/Users/s-a-c/dotfiles/dot-config/ai/guidelines.md) v9ab717af287538a58515d2f3369d011f40ef239829ec614afadfc1cc419e5f20
# Sensitive Actions Rule Citation:
#  - CI configuration rule [/Users/s-a-c/dotfiles/dot-config/ai/guidelines.md](/Users/s-a-c/dotfiles/dot-config/ai/guidelines.md:8-14)
#  - Security & secret handling [/Users/s-a-c/dotfiles/dot-config/ai/guidelines.md](/Users/s-a-c/dotfiles/dot-config/ai/guidelines.md:16-21)
#  - Path Policy [/Users/s-a-c/dotfiles/dot-config/ai/guidelines.md](/Users/s-a-c/dotfiles/dot-config/ai/guidelines.md:23-28)

set -u

print_section() {
  echo "\n=== $1 ==="
}

check_tool() {
  local name="$1"
  local cmd="$2"
  local ver_flag="${3:---version}"
  if command -v "$cmd" >/dev/null 2>&1; then
    local ver
    ver=$("$cmd" "$ver_flag" 2>&1 | head -n1)
    echo "[OK] $name: $ver"
  else
    echo "[MISSING] $name"
  fi
}

print_section "Environment"
print -r -- "SHELL=${SHELL:-}"
print -r -- "ZSH_VERSION=${ZSH_VERSION:-}"
print -r -- "OSTYPE=${OSTYPE:-}"
print -r -- "PATH=$PATH"

print_section "Git/Submodules"
if command -v git >/dev/null 2>&1; then
  git --version
  echo "repo root: ${GITHUB_WORKSPACE:-$(git rev-parse --show-toplevel 2>/dev/null || pwd)}"
  git submodule sync --recursive || true
  git submodule status --recursive || true
else
  echo "git not available"
fi

print_section "Core tools"
check_tool "zsh" zsh "--version"
check_tool "bash" bash "--version"
check_tool "git" git "--version"
check_tool "awk" awk "--version"
check_tool "sed" sed "--version"
check_tool "grep" grep "--version"

print_section "CLI ecosystem"
check_tool "rg (ripgrep)" rg "--version"
check_tool "fd" fd "--version"
check_tool "fzf" fzf "--version"
check_tool "bat" bat "--version"
check_tool "eza" eza "--version"
check_tool "lsd" lsd "--version"
check_tool "delta" delta "--version"
check_tool "gh" gh "--version"
check_tool "zoxide" zoxide "--version"
check_tool "starship" starship "--version"

print_section "Pkg managers & env"
check_tool "brew" brew "--version"
check_tool "nix" nix "--version"
check_tool "direnv" direnv "--version"

print_section "Security"
check_tool "gpg" gpg "--version"
check_tool "ssh" ssh "-V"

print_section "Summary"
echo "Preflight completed. Missing tools are non-fatal in smoke stage."
