config.load_autoconfig()
c.editor.command = [
    "ghostty",
    "-e",
    "nvim",
    "{file}",
    "-c",
    "normal {line}G{column0}l",
]
config.bind("pr", "open -p")
config.bind("cs", "config-source")
config.bind(",b", "spawn --userscript qute-bitwarden-search-rbw -n")
config.bind(",p", "spawn --userscript qute-bitwarden-search-rbw -wn")
config.bind(",u", "spawn --userscript qute-bitwarden-search-rbw -en")

# Hand videos to mpv via umpv, which appends to a running instance instead of
# opening a second window. No options may be passed - umpv treats them as files.
config.bind(",m", "hint links spawn python3 /usr/share/mpv/scripts/umpv {hint-url}")
config.bind(",M", "spawn python3 /usr/share/mpv/scripts/umpv {url}")

config.bind("co", "set content.proxy socks://127.0.0.1:9050")
config.bind("cO", "set content.proxy system")
