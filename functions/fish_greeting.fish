# Taken from https://github.com/clo4/nix-dotfiles/blob/d504db9c6a0ae2cf326b86b2004736d5ad39bc41/config/fish/functions/fish_greeting.fish
function fish_greeting
    if not grep -qE '^auth\\s+sufficient\\s+pam_tid\\.so' /etc/pam.d/sudo_local
        echo
        gum style \
            --foreground 3 \
            --border-foreground 1 \
            --bold \
            --border rounded \
            --align center \
            --width 50 \
            --margin "1 3" \
            --padding "1 4" \
            'Touch ID will not work with sudo until the system configuration has been reapplied.'
    end
end
