if status is-interactive
    # zellij auto-start
    if not set -q ZELLIJ; /opt/homebrew/bin/zellij attach -c default; end

    # paths
    fish_add_path /opt/homebrew/bin
    fish_add_path $HOME/.bun/bin
    fish_add_path $HOME/Library/Python/3.9/bin
    fish_add_path $HOME/.codeium/windsurf/bin
    fish_add_path $HOME/.antigravity/antigravity/bin
    fish_add_path $HOME/Library/pnpm
    fish_add_path $HOME/.config/herd-lite/bin

    # env vars
    set -gx BUN_INSTALL $HOME/.bun
    set -gx PNPM_HOME $HOME/Library/pnpm
    set -gx NVM_DIR $HOME/.nvm
    set -gx PHP_INI_SCAN_DIR "$HOME/.config/herd-lite/bin:$PHP_INI_SCAN_DIR"

    # aliases
    alias v 'fd --type f --hidden --exclude .git | fzf-tmux -p 80%,80% --reverse --preview "bat --color=always --theme=Catppuccin\ Mocha --style=numbers --line-range=:500 {}" | xargs nvim'
    alias permit 'cd /Users/johnmistreanu/Code/brainco/permitting/'
    alias us 'cd /Users/johnmistreanu/Code/brainco/permitting/apps/us-web-app'
    alias cdbr 'cd /Users/johnmistreanu/Code/brainco'
    alias mlcheck 'cd /Users/johnmistreanu/Code/brainco/permitting/ml && make lint-fix && make typecheck'

    # zoxide
    zoxide init fish | source

    # claude - run without CLAUDECODE flag
    function claude
        env -u CLAUDECODE command claude $argv
    end
end
