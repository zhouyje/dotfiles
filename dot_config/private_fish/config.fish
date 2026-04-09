
if status is-interactive
    set fish_greeting ""
    /opt/homebrew/bin/brew shellenv | source
    starship init fish | source
    fnm env --use-on-cd --shell fish | source
end

# 代理设置 
function proxy
    set -gx http_proxy "http://127.0.0.1:7897"
    set -gx https_proxy "http://127.0.0.1:7897"
    set -gx ALL_PROXY "socks5://127.0.0.1:7897"
    echo "终端代理已开启"
end

function unproxy
    set -e http_proxy
    set -e https_proxy
    set -e ALL_PROXY
    echo "终端代理已关闭"
end

# Added by OrbStack: command-line tools and integration
# This won't be added again if you remove it.
source ~/.orbstack/shell/init2.fish 2>/dev/null || :
