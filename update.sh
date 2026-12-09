cp README.template.md _README.md

_stat() {
    repo=$1
    r=$(curl -s "https://api.github.com/repos/$repo?page=$i&per_page=1")
    star=$(echo $r | jq '.stargazers_count')
    fork=$(echo $r | jq '.forks')
    # 仓库尚未公开时显示 -
    [ "$(echo $r | jq -r '.message')" = "Not Found" ] && star=0 fork=0 && s=- || s=
    echo "$repo,$star,$fork"
    [ "$star" -ge 0 ] && sed -i "s|{$repo/star}|$(printf '%4s' "${s:-$star}")|g" _README.md || exit 0
    [ "$fork" -ge 0 ] && sed -i "s|{$repo/fork}|$(printf '%4s' "${s:-$fork}")|g" _README.md || exit 0
}

_stat yaocccc/pi
_stat yaocccc/mogu
_stat yaocccc/dwm
_stat yaocccc/nvim
_stat yaocccc/omz
_stat yaocccc/wallpaper
_stat yaocccc/yaocccc
mv _README.md README.md
