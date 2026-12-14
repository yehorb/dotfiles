# shellcheck shell=bash

echo "Migrate stowed Bash snippets to the XDG layout"

dotfiles=$(realpath -e "$HOME/.dotfiles")
legacy="$HOME/.bashrc.d"
declare -A packages=()
obsolete=()

# After a pull, Stow's old links can be dangling. Match their destinations
# before restowing, since some packages were only installed for one snippet.
legacy_link() {
  local package=$1 suffix=${2:+/$2}
  local link="$legacy$suffix"
  if [[ -L $link && $(realpath -m "$link") == "$dotfiles/$package/dot-bashrc.d$suffix" ]]; then
    packages[$package]=1
    obsolete+=("$link")
  fi
}

if [[ $HOME/.bashrc -ef $dotfiles/bash/dot-bashrc && ! -e $HOME/.local/share/bash/config.bash ]]; then
  packages[bash]=1
fi
if [[ $HOME/.config/home-manager/home.nix -ef $dotfiles/home-manager/dot-config/home-manager/home.nix &&
  ! -e $HOME/.local/share/bash/vendor_conf.d/fzf.bash ]]; then
  packages["home-manager"]=1
fi

if [[ -L $legacy ]]; then
  # Stow may have folded the entire directory into a single symlink.
  for package in bash home-manager stow sudo-rs; do
    legacy_link "$package"
  done
else
  for name in envs fns init; do
    legacy_link bash "$name"
  done
  legacy_link home-manager hm-init
  legacy_link stow stow.sh
  legacy_link sudo-rs sudo-rs.sh
fi

if ((${#packages[@]})); then
  # Only deploy the new XDG files. Leave existing startup files alone.
  options=(--ignore='^(dot-|\.)bash(rc(\.d)?|_profile)$')
  # Keep Home Manager's config link unless Stow must unfold all of ~/.config
  # to make room for ~/.config/bash.
  if [[ ! $HOME/.config -ef $dotfiles/home-manager/dot-config ]]; then
    options+=(--ignore='(^|/)home-manager$')
  fi
  stow --dir="$dotfiles" --target="$HOME" --dotfiles --no-folding "${options[@]}" --restow "${!packages[@]}"
fi

for link in "${obsolete[@]}"; do
  if [[ -L $link && ! -e $link ]]; then
    unlink "$link"
  fi
done

if [[ -L $legacy ]]; then
  echo "Review $legacy manually: Bash no longer loads this symlink."
elif [[ -d $legacy ]]; then
  shopt -s nullglob dotglob
  remaining=("$legacy"/*)
  if ((${#remaining[@]})); then
    echo "Bash no longer loads these files. Move personal snippets to ~/.config/bash/conf.d/ and software integrations to ~/.local/share/bash/vendor_conf.d/ with a .bash extension:"
    printf '  %q\n' "${remaining[@]}"
  else
    rmdir "$legacy"
  fi
fi
