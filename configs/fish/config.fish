set -gx EDITOR nvim
set -gx TERMINAL alacritty

if status is-interactive
    fastfetch
end

fish_add_path ~/.local/bin

alias ls="eza --icons"
alias ll="eza -lah --icons"
alias cat="bat"
alias grep="rg"