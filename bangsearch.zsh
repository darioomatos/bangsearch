#!/usr/bin/env zsh
#
# dsearch — menu rápido de bangs do DuckDuckGo via ddgr
# Uso: ./dsearch.zsh
#
# Requer: ddgr (obrigatório), fzf (opcional, senão cai pro `select` do zsh)
# Instalar: yay -S ddgr fzf

typeset -A BANGS
BANGS=(
  "YouTube"        "!yt"
  "GitHub"         "!github"
  "GitLab"         "!gitlab"
  "Stack Overflow" "!so"
  "Reddit"         "!reddit"
  "Wikipedia (pt)" "!wpt"
  "Wikipedia (en)" "!w"
  "Arch Wiki"      "!aw"
  "AUR"            "!aur"
  "Exploit-DB"     "!exploitdb"
  "CVE / NVD"      "!cve"
  "Hacker News"    "!hn"
  "npm"            "!npm"
  "PyPI"           "!pypi"
  "crates.io"      "!crates"
  "Imagens"        "!i"
  "Notícias"       "!n"
  "Mapas"          "!m"
  "Sem bang (web)" ""
)

# ordem de exibição (zsh associative arrays não garantem ordem)
ORDER=(
  "YouTube" "GitHub" "GitLab" "Stack Overflow" "Reddit"
  "Wikipedia (pt)" "Wikipedia (en)" "Arch Wiki" "AUR"
  "Exploit-DB" "CVE / NVD" "Hacker News"
  "npm" "PyPI" "crates.io"
  "Imagens" "Notícias" "Mapas" "Sem bang (web)"
)

if ! command -v ddgr >/dev/null 2>&1; then
  echo "ddgr não encontrado. Instale com: yay -S ddgr" >&2
  exit 1
fi

choice=""

if command -v fzf >/dev/null 2>&1; then
  choice=$(printf '%s\n' "${ORDER[@]}" | fzf --prompt="Buscar em > " --height=40% --reverse --border)
else
  echo "Selecione onde buscar:"
  select opt in "${ORDER[@]}"; do
    [[ -n "$opt" ]] && choice="$opt" && break
  done
fi

[[ -z "$choice" ]] && { echo "Nenhuma opção selecionada."; exit 0; }

bang="${BANGS[$choice]}"

echo -n "Buscar por: "
read -r query

if [[ -n "$bang" ]]; then
  ddgr --unsafe --noua --noprompt "$bang" "$query"
else
  ddgr --unsafe --noua --noprompt "$query"
fi
