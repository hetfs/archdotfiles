if status is-interactive

    # ┌───┐ ┌───┐ ┌───┐ ┌───┐ ┌───┐
    # │ H │ │ E │ │ T │ │ F │ │ S │
    # └───┘ └───┘ └───┘ └───┘ └───┘
    # ===========================================================
    # HETFS LTD. - Code for a Brighter Future
    # https://github.com/hetfs/archdotfiles
    # ===========================================================

    # ===== Environment Variables =====

    set -gx NVM_DIR "$HOME/.config/nvm"

    set -gx MANPAGER 'nvim --cmd ":lua vim.g.noplugins=1" +Man!'
    set -gx MANWIDTH 999

    set -gx EDITOR nvim
    set -gx VISUAL nvim

    set -gx CDPATH .

    # Add existing directories without duplicating PATH entries.
    set -l hetfs_paths \
        /usr/sbin \
        /usr/local/sbin \
        "$HOME/.local/bin" \
        "$HOME/.cargo/bin" \
        "$HOME/go/bin"

    if set -q CARGO_HOME
        set -a hetfs_paths "$CARGO_HOME/bin"
    end

    if set -q GOPATH
        set -a hetfs_paths "$GOPATH/bin"
    end

    if set -q NPM_CONFIG_PREFIX
        set -a hetfs_paths "$NPM_CONFIG_PREFIX/bin"
    end

    if set -q TFENV
        set -a hetfs_paths "$TFENV/bin"
    end

    set -l xdg_data_home "$HOME/.local/share"

    if set -q XDG_DATA_HOME
        set xdg_data_home "$XDG_DATA_HOME"
    end

    set -a hetfs_paths "$xdg_data_home/nvim/mason/bin"

    for directory in $hetfs_paths
        if test -d "$directory"
            fish_add_path --global --prepend "$directory"
        end
    end

    set -e hetfs_paths
    set -e xdg_data_home

    # ===== Aliases =====

    alias c='clear'
    alias e='nvim'
    alias se='sudo nvim'

    alias cd..='cd ../'
    alias psef='ps -ef'

    alias ZZ='exit'

    alias vi='nvim'
    alias nv='nvim'
    alias cat='bat'

    alias shell='exec "$SHELL" -l'

    alias disks='echo "╓───── m o u n t . p o i n t s"; echo "╙────────────────────────"; lsblk -a; echo ""; echo "╓───── d i s k . u s a g e"; echo "╙────────────────────────"; df -h'

    alias ag='ag --color --color-line-number "0;35" --color-match "46;30" --color-path "4;36"'
    alias aga='ag --hidden --color --color-line-number "0;35" --color-match "46;30" --color-path "4;36"'

    alias tree='tree -CAFa -I "CVS|*.*.package|.svn|.git|.hg|node_modules|bower_components" --dirsfirst'

    alias curlh='curl -sILX GET'
    alias xyzzy='echo nothing happens'

    # Destructive aliases and command overrides are intentionally omitted.
    # Keep rm, cp, scp, and mkdir behavior unchanged.

    # ===== Python =====

    alias py='python3'
    alias py314='python3.14'

    # ===== Common Utilities =====

    alias vimdiff='nvim -d'

    # ===== eza Aliases =====

    if command -q eza
        alias ls='eza --color=always --icons=always'
        alias ll='eza -lh --icons=always --group-directories-first'
        alias la='eza -lha --icons=always --group-directories-first'
        alias lt='eza --tree --level=2 --icons'
        alias lgit='eza --git --long --icons'
    end

    # ===== Custom Functions =====

    # Display file permissions in a numeric-style format.
    function l
        command ls -gGAhF --color=always $argv |
            sed \
                -e 's/--x/1/g;s/-w-/2/g;s/-wx/3/g;s/r--/4/g;s/r-x/5/g;s/rw-/6/g;s/rwx/7/g;s/---/0/g;s/rwt/7/g' |
            sed 's/^\(....\) [[:digit:]] /\1 /'
    end

    # ===== Catppuccin Theme =====

    if set -q TERMINAL_BACKGROUND; and test "$TERMINAL_BACKGROUND" = light
        set -gx CATPPUCCIN_FLAVOR latte
    else
        set -gx CATPPUCCIN_FLAVOR mocha
    end

    # ===== Starship Prompt =====

    set -gx STARSHIP_CONFIG "$HOME/.config/starship/starship.toml"

    if command -q starship
        starship init fish | source
    end

    # ===== zoxide =====

    if command -q zoxide
        zoxide init fish | source
    end

end
