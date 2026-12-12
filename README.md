# dotfiles

Configuração das ferramentas de terminal que uso no CachyOS, toda na paleta
**Tokyo Night** com o fundo cinza-escuro do herdr. O desktop é o **KDE Plasma** (Wayland) da instalação do
CachyOS, sem config aqui.

Os arquivos são organizados em pacotes [GNU Stow](https://www.gnu.org/software/stow/):
cada diretório do primeiro nível replica a hierarquia a partir do `$HOME`.

## Instalação

```bash
git clone git@github.com:jeansflores/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install-deps.sh --stow
```

Numa máquina zerada, isto é o último passo de um roteiro maior — chave SSH, yay,
Chrome, Slack, grupo do Docker e o acerto de teclado no GRUB estão num
[gist à parte](https://gist.github.com/jeansflores/77b80c867a276d5c27a9bfbb401f9903).
O que precisa casar entre os dois é só isto:

> **Não use `stow *`.** Num `$HOME` limpo, o stow sem `--no-folding` transforma o
> `~/.config` inteiro num link para dentro deste repositório, e o `*` ainda
> tentaria stowar o `README.md` e o próprio `install-deps.sh`. O
> `install-deps.sh --stow` usa `--no-folding` e aplica só os 8 pacotes de verdade.

O script faz, nesta ordem: instala os pacotes do pacman, instala pelo `mise` as
ferramentas que não existem no pacman, habilita os serviços e aplica os symlinks.

Para só ver o que seria instalado:

```bash
./install-deps.sh --print
```

### O que vem de onde

| | vem de | por quê |
| --- | --- | --- |
| kitty, btop, stow, mise, … | `pacman` | estão em `PKGS` no script |
| **herdr**, **neovim**, **lazydocker** | `mise` | não existem nos repositórios; estão em `MISE_TOOLS` |

O `mise` instala os binários em `~/.local/share/mise/`, e os **shims não estão
no `PATH` de processos subidos pelo desktop** — atalhos de teclado e lançadores
não passam por shell de login. Por isso o atalho do herdr usa o caminho
absoluto do shim. Se uma dessas ferramentas funcionar no terminal mas não por
um atalho, é aqui que se olha.

### Depois de instalar

1. **Troque o shell de login para o fish:** `chsh -s /usr/bin/fish` (pede a
   senha; vale a partir do próximo login).
2. **Abra o Neovim uma vez.** O lazy.nvim instala os plugins no primeiro
   arranque, incluindo o colorscheme.

Para aplicar (ou remover) um pacote isolado:

```bash
stow --no-folding nvim     # aplica
stow -D nvim               # remove
```

> O `--no-folding` cria um symlink por **arquivo**, nunca do diretório inteiro.
> Sem isso, um app que grava no próprio diretório de config passaria a gravar
> dentro do repositório.

## Pacotes

| Pacote | O que cobre |
| --- | --- |
| `kitty` | terminal |
| `herdr` | multiplexador de agentes |
| `nvim` | Neovim (LazyVim) |
| `btop` | monitor de sistema |
| `fish` | shell de login: mise, starship, pyenv e as envs do `api_gv3` |
| `starship` | prompt do shell (ícone de branch no tamanho cheio) |
| `gitconfig` | git |

## fish

O fish lê o `config.fish` em toda execução, inclusive não interativa (`fish -c`,
comando remoto via ssh), ao contrário do `.bashrc`. Por isso os shims do mise
entram no `PATH` antes do `status is-interactive`: é o que deixa o app do Herdr
Mobile achar o `herdr` ao conectar por ssh.

As envs do `api_gv3` vêm de `~/work/api_gv3/.env` (fora do git), em
`conf.d/api_gv3.fish`. O `.env` tem sintaxe de shell POSIX, então quem o
interpreta é o bash, e o fish só importa as variáveis que ele define.

O `fish_variables` (variáveis universais) fica fora do repositório: o fish
reescreve esse arquivo sozinho.

## Paleta

Uma paleta só, **Tokyo Night** (variante *night*) com o **fundo cinza-escuro do
herdr-app** (`#17191d`): as cores de texto e os 16 ANSI são as do
[tokyonight.nvim](https://github.com/folke/tokyonight.nvim); só os fundos, que
no tema original têm um tom azulado (`#1a1b26`, `#16161e`), viram `#17191d`
(editor, terminal) e `#131418` (sidebar, statusline, floats, barra de abas).
O `#17191d` veio de um print do herdr-app, que pinta a própria interface nesse
tom; preto puro ficava pesado ao lado dele.

| arquivo | o que tem |
| --- | --- |
| `kitty/.config/kitty/current-theme.conf` | `extras/kitty/tokyonight_night.conf` do tokyonight.nvim, incluído pelo `kitty.conf`, com os fundos trocados |
| `btop/.config/btop/themes/tokyo_night_black.theme` | o `tokyo-night.theme` que vem com o btop, com `main_bg` trocado |
| `herdr/.config/herdr/config.toml` | herdr TUI: tema `terminal` + fundos `#17191d`/`#131418` em `[theme.custom]` |
| `herdr/.config/herdr-app/themes/tokyonight-black.json` | herdr-app: 16 ANSI do Tokyo Night, acento `blue`, escolhido no `settings.json` |
| `nvim/…/plugins/colorscheme.lua` | `tokyonight-night` com `on_colors` só nos fundos (`bg`, `bg_dark`, `bg_float`, `bg_sidebar`, `bg_statusline`, `bg_popup`) |

| papel | hex | | papel | hex |
| --- | --- | --- | --- | --- |
| `bg` (fundo) | `#17191d` (original: `#1a1b26`) | | `red` | `#f7768e` |
| `bg_dark` (sidebar, floats) | `#131418` (original: `#16161e`) | | `magenta` | `#bb9af7` |
| `bg_highlight` | `#292e42` | | `orange` | `#ff9e64` |
| seleção (`bg_visual`) | `#283457` | | `yellow` | `#e0af68` |
| `terminal_black` | `#414868` | | `green` | `#9ece6a` |
| `comment` | `#565f89` | | `teal` | `#73daca` |
| `fg_dark` | `#a9b1d6` | | `cyan` | `#7dcfff` |
| `fg` (texto, cursor) | `#c0caf5` | | `blue` | `#7aa2f7` |

O `blue` é o acento (aba ativa do kitty, herdr). Destaques como a seleção e a
linha ativa continuam no azul escuro do tema: só os fundos mudam.

Quem decide *qual cor vai em qual token* no nvim é o próprio tokyonight, sem
override; os níveis de colchete são o `rainbow-delimiters.nvim` com as cores da
integração do tokyonight.

### VSCode

O VSCode usa o tema **Catppuccin Mocha** da loja (extensão
`Catppuccin.catppuccin-vsc`), sem nada neste repositório: a extensão e o
`workbench.colorTheme` chegam pelo Settings Sync.

### herdr

O tema `terminal` do herdr deriva dos 16 ANSI do terminal, mas põe o *texto*
sobre a *cor de acento* — em paleta escura os dois são tons claros e o
contraste cai para 1.4-2.8:1. A tabela `[theme.custom]` troca os fundos pelos
fundos escuros da paleta e o texto volta a sentar sobre escuro.

O herdr-app (a janela nativa) usa o tema `tokyonight-black.json`, com o mesmo
fundo `#17191d` e o `blue` de acento, escolhido para a aparência escura no
`settings.json`.

O herdr às vezes reescreve o próprio `config.toml`. Se o `git status` acusar
mudança nele, foi isso.

### Fonte

A monoespaçada do terminal é a **IosevkaTerm Nerd Font**: estreita, cabe mais
código por linha e funciona bem com o nvim em splits. Use a variante sem
"Mono" — na "Mono" os ícones são espremidos em uma célula e ficam minúsculos.
