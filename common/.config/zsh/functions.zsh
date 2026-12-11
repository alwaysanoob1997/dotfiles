# Open a file: text in $EDITOR, everything else through the desktop opener.
function o() {
	if (( $# == 0 )); then
		print -u2 "usage: o FILE..."
		return 1
	fi

	local f mime
	local -a opener=(open)
	[[ $OSTYPE == linux* ]] && opener=(gio open --)

	for f in "$@"; do
		if [[ ! -e $f ]]; then
			print -u2 "o: no such file: $f"
			continue
		fi

		mime=$(file -b --mime-type -- "$f")
		case $mime in
			text/*|application/json|application/xml|application/javascript|application/toml|application/x-yaml|application/x-shellscript|inode/x-empty)
				${=EDITOR} -- "$f"
				;;
			*)
				# Detach the GUI launcher from this terminal so its stderr can't scribble over a TUI.
				# shortcut: launch errors are hidden, run the opener manually if nothing opens
				$opener "$f" </dev/null >/dev/null 2>&1
				;;
		esac
	done
}

# For Yazi - change directory based on movement in yazi.
function y() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	command yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd < "$tmp"
	[ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd"
	command rm -f -- "$tmp"
}

# Use fd (https://github.com/sharkdp/fd) for listing path candidates.
# - The first argument to the function ($1) is the base path to start traversal

_fzf_compgen_path() {
  fd --hidden --exclude .git . "$1"
}

# Use fd to generate the list for directory completion
_fzf_compgen_dir() {
  fd --type=d --hidden --exclude .git . "$1"
}

# Advanced customization of fzf options via _fzf_comprun function
# - The first argument to the function is the name of the command.
# - You should make sure to pass the rest of the arguments to fzf.
_fzf_comprun() {
  local command=$1
  shift

  case "$command" in
    cd)           fzf --preview 'eza -a --tree --color=always {} | head -200' "$@" ;;
    export|unset) fzf --preview "eval 'echo \${}'"         "$@" ;;
    ssh)          fzf --preview 'dig {}'                   "$@" ;;
    *)            fzf --preview "$show_file_or_dir_preview" "$@" ;;
  esac
}

