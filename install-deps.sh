#!/usr/bin/env bash
#
# install-deps.sh — dependências destes dotfiles (Arch/CachyOS com XFCE)
#
#   ./install-deps.sh            instala os pacotes e habilita os serviços
#   ./install-deps.sh --print    só imprime a linha do pacman, para colar num gist
#   ./install-deps.sh --stow     instala, habilita e aplica os pacotes stow
#
set -euo pipefail

# ---------------------------------------------------------------------------
# Pacotes
#
# O desktop é o XFCE (X11). Aqui ficam só as ferramentas que estes dotfiles
# configuram.
# ---------------------------------------------------------------------------
PKGS=(
    # Terminal e ferramentas
    kitty                       #     terminal
    btop
    fish                        #     shell
    starship                    #     prompt do shell
    xclip                       #     área de transferência do Neovim no X11

    # Desktop
    xfce4
    xfce4-goodies               #     inclui o Whisker Menu
    xcape                       #     toque na Super abre o Whisker Menu
    polkit-gnome                #     agente de senha do polkit (pkexec)

    # Sistema
    power-profiles-daemon       #     perfis de energia

    # Fontes
    ttf-iosevkaterm-nerd        #     monoespaçada do terminal

    # Dotfiles
    stow

    # Gerenciador das ferramentas que não vêm do pacman (ver abaixo)
    mise
)

# Ferramentas que o mise instala, e não o pacman.
#
#   herdr       o pacote `herdr`
#   neovim      o pacote `nvim`
#   lazydocker  TUI do Docker
MISE_TOOLS=(herdr neovim lazydocker)

STOW_PKGS=(btop fish gitconfig herdr kitty nvim starship)

print_line() {
    printf 'sudo pacman -S --needed %s\n' "${PKGS[*]}"
    printf 'mise use -g %s\n' "$(printf '%s@latest ' "${MISE_TOOLS[@]}")"
}

case "${1:-}" in
    --print|-p)
        print_line
        exit 0
        ;;
    --help|-h)
        sed -n '2,7p' "$0" | sed 's/^# \{0,1\}//'
        exit 0
        ;;
esac

command -v pacman >/dev/null || { echo "Este script é para Arch/CachyOS." >&2; exit 1; }

echo "==> Instalando pacotes"
sudo pacman -S --needed "${PKGS[@]}"

echo
echo "==> Instalando as ferramentas do mise"
if command -v mise >/dev/null; then
    for tool in "${MISE_TOOLS[@]}"; do
        mise use -g "$tool@latest"
    done
else
    echo "    (pulei: mise não encontrado)"
fi

echo
echo "==> Habilitando serviços do sistema"
sudo systemctl enable --now power-profiles-daemon.service bluetooth.service

if [[ "${1:-}" == "--stow" ]]; then
    echo
    echo "==> Aplicando os pacotes stow"
    cd "$(dirname "$(readlink -f "$0")")"
    # --no-folding cria symlink por arquivo, nunca do diretório inteiro: assim
    # apps que escrevem no próprio diretório de config não sujam o repositório.
    stow --no-folding "${STOW_PKGS[@]}"
    # O xfce é a exceção: o xfconfd salva gravando um arquivo novo por cima, o que
    # troca um symlink por arquivo comum. Por isso o diretório
    # xfce-perchannel-xml inteiro vira um link (folding), e os pais têm que
    # existir antes para o stow não linkar o ~/.config todo.
    mkdir -p ~/.config/xfce4/xfconf ~/.config/autostart
    stow xfce
fi

cat <<'EOF'

==> Pronto.

Passos que continuam manuais:
  - troque o shell de login para o fish: chsh -s /usr/bin/fish
  - abra o Neovim uma vez para o lazy.nvim instalar os plugins
EOF
