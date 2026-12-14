# Bash configuration discovery, adapted from fish-shell/share/config.fish.
# https://github.com/fish-shell/fish-shell/blob/master/share/config.fish
#
# Unlike Fish's `set -l`, Bash has no file-local scope when sourcing at the
# top level. Prefix temporary variables with __bash_ and unset them after use.
# Search only user and user-installed vendor directories, using an associative
# array instead of Fish's list to track snippet names.

if [[ ${XDG_CONFIG_HOME:-} == /* ]]; then
  __bash_config_dir=$XDG_CONFIG_HOME/bash
else
  __bash_config_dir=$HOME/.config/bash
fi
__bash_vendor_confdirs=$__bash_user_data_dir/vendor_conf.d

# As last part of initialization, source the conf directories.
# Implement precedence (User > Vendor) by basically doing "basename".
declare -A __bash_sourcelist=()
for __bash_file in "$__bash_config_dir"/conf.d/*.bash "$__bash_vendor_confdirs"/*.bash; do
  __bash_basename=${__bash_file##*/}
  [[ -v '__bash_sourcelist[$__bash_basename]' ]] && continue
  __bash_sourcelist[$__bash_basename]=1
  # Also skip non-files or unreadable files.
  # This allows one to use e.g. symlinks to /dev/null to "mask" something (like in systemd).
  # shellcheck source=/dev/null
  [[ -f $__bash_file && -r $__bash_file ]] && source "$__bash_file"
done
unset __bash_file __bash_basename __bash_sourcelist __bash_vendor_confdirs

if [[ -f $__bash_config_dir/config.bash && -r $__bash_config_dir/config.bash ]]; then
  # shellcheck source=/dev/null
  source "$__bash_config_dir/config.bash"
fi
unset __bash_config_dir
