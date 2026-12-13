# Start Quickshell in configuration folder
qs -p ~/.config/dotfiles-settings-quickshell &

# Toggle Settings App
qs -p ~/.config/dotfiles-settings-quickshell ipc call settings toggle

onClicked: {
    // This tells the background daemon to show the other window
    Quickshell.execute(["qs", "-p", Quickshell.env("HOME") + "/.config/dotfiles-settings-quickshell", "ipc", "call", "settings", "open"])
}
