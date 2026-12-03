source /usr/share/cachyos-fish-config/cachyos-config.fish
starship init fish | source
# overwrite greeting
# potentially disabling fastfetch
#function fish_greeting
#    # smth smth
#end

# Added by LM Studio CLI (lms)
set -gx PATH $PATH /home/simon/.lmstudio/bin
# End of LM Studio CLI section

if status is-interactive; and set -q SSH_CONNECTION; and not set -q SYSTEMD_INHIBITED
    set -x SYSTEMD_INHIBITED 1
    exec systemd-inhibit --what=idle:sleep --who="SSH Session" --why="Active remote SSH connection" fish
end
