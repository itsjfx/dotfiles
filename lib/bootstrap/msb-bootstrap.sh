#!/usr/bin/env bash

set -eu -o pipefail

log() { ( set +x; printf '\e[1;35mINFO\t\e[0;35m%s\e[m\n' "$*" ) >&2; }

log user bootstrap

useradd -m -G wheel -s /bin/zsh jfx

echo 'jfx ALL=(ALL:ALL) NOPASSWD: ALL' > /etc/sudoers.d/99-jfx
chmod 440 /etc/sudoers.d/99-jfx
visudo -c

sudo -iu jfx bash <<'EOF'
git init --bare ~/.dotfiles
config() { /usr/bin/git --git-dir="$HOME/.dotfiles/" --work-tree="$HOME" "$@"; }

config remote add origin https://github.com/itsjfx/dotfiles.git
config config status.showUntrackedFiles no
config fetch origin
config checkout -f -B master origin/master

# if ! command -vp yay &>/dev/null; then
#     (
#         echo 'Doing initial install of yay' >&2
#         cd "$(mktemp -d)"
#         git clone https://aur.archlinux.org/yay.git || true
#         cd yay
#         makepkg -si
#         yay -Y --gendb
#     )
# fi

bash "$HOME/lib/bootstrap/user.sh"
bash "$HOME/lib/bootstrap/straps/claude"
bash "$HOME/lib/bootstrap/straps/opencode"
EOF

log bootstrap done
