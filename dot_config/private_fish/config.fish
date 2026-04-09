
if status is-interactive
    set fish_greeting ""
    /opt/homebrew/bin/brew shellenv | source
    starship init fish | source
    fnm env --use-on-cd --shell fish | source
end
if command nc -z 127.0.0.1 7897 >/dev/null 2>&1
    set -gx http_proxy  http://127.0.0.1:7897
    set -gx https_proxy http://127.0.0.1:7897
    set -gx no_proxy localhost,127.0.0.1,.local
else
    set -e http_proxy
    set -e https_proxy
    set -e no_proxy
end
# Added by OrbStack: command-line tools and integration
# This won't be added again if you remove it.
source ~/.orbstack/shell/init2.fish 2>/dev/null || :
