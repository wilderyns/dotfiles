# macOS packages. The official mise installer handles mise itself.
# Development CLIs, runtimes and document tools live in mise.

# Bootstrap, shell and system utilities
brew 'chezmoi'
brew 'git'
brew 'zsh'
brew 'starship'
brew 'wget'
brew 'curl'
brew 'rclone'
brew 'gnu-tar'
brew 'gzip'
brew 'gawk'
brew 'coreutils'
brew 'findutils'
brew 'ripgrep'
brew 'fd'
brew 'fzf'
brew 'zoxide'
brew 'tmux'
brew 'make'
brew 'gpg'
brew 'telnet' if OS.mac?
brew 'mole' if OS.mac?
brew 'yt-dlp'
brew 'openvpn'
brew 'aspell'

# Native build dependencies and local database services
brew 'openssl@3'
brew 'readline'
brew 'sqlite'
brew 'xz'
brew 'zlib'
brew 'libyaml'
brew 'libpq'
brew 'mysql'
brew 'postgresql@18'
brew 'redis'
brew 'watchman'

# Additional native build dependencies
brew 'autoconf'
brew 're2c'
brew 'freetype'
brew 'gd' # Shared library used by mise-built PHP.
brew 'jpeg-turbo'
brew 'libpng'
brew 'webp'
brew 'gmp'
brew 'libsodium'
brew 'gdbm'
brew 'ncurses'
brew 'bison'
brew 'bzip2'
brew 'gettext'
brew 'icu4c'
brew 'libedit'
brew 'libiconv'
brew 'libxml2'
brew 'libzip'
brew 'oniguruma'
brew 'pkgconf'

# Native Docker Keychain integration
brew 'docker-credential-helper' if OS.mac?

# Emacs Plus and Deskflow. Limit trust to the individual casks.
tap 'd12frosted/emacs-plus' if OS.mac?
cask 'd12frosted/emacs-plus/emacs-plus-app', trusted: true if OS.mac?
tap 'deskflow/tap' if OS.mac?
cask 'deskflow/tap/deskflow', trusted: true if OS.mac?

# macOS applications
cask 'jamovi' if OS.mac?
cask 'zed' if OS.mac?
cask 'codex' if OS.mac?
cask 'db-browser-for-sqlite' if OS.mac?
cask 'pgadmin4' if OS.mac?
cask 'jagex' if OS.mac?
cask '1password' if OS.mac?
cask '1password-cli' if OS.mac?
cask 'appcleaner' if OS.mac?
cask 'etcher' if OS.mac?
cask 'chatgpt' if OS.mac?
cask 'daisydisk' if OS.mac?
cask 'discord' if OS.mac?
cask 'cyberduck' if OS.mac?
cask 'mongodb-compass' if OS.mac?
cask 'firefox' if OS.mac?
cask 'github' if OS.mac?
cask 'google-chrome' if OS.mac?
cask 'ghostty' if OS.mac?
cask 'microsoft-teams' if OS.mac?
cask 'moonlight' if OS.mac?
cask 'obsidian' if OS.mac?
cask 'bruno' if OS.mac?
cask 'libreoffice' if OS.mac?
cask 'protonvpn' if OS.mac?
cask 'runelite' if OS.mac?
cask 'scrivener' if OS.mac?
cask 'steam' if OS.mac?
cask 'syncthing-app' if OS.mac?
cask 'the-unarchiver' if OS.mac?
brew 'tailscale' if OS.mac?
cask 'tailscale-app' if OS.mac?
cask 'tunnelblick' if OS.mac?
cask 'vlc' if OS.mac?
cask 'whatsapp' if OS.mac?
cask 'windows-app' if OS.mac?
cask 'utm' if OS.mac?
cask 'zotero' if OS.mac?

# Fonts
cask 'font-anonymous-pro' if OS.mac?
cask 'font-caskaydia-cove-nerd-font' if OS.mac?
cask 'font-fira-code-nerd-font' if OS.mac?
cask 'font-fira-code' if OS.mac?
cask 'font-fira-mono-for-powerline' if OS.mac?
cask 'font-fira-mono-nerd-font' if OS.mac?
cask 'font-fira-mono' if OS.mac?
cask 'font-hack-nerd-font' if OS.mac?
cask 'font-hack' if OS.mac?
cask 'font-inconsolata' if OS.mac?
cask 'font-iosevka-nerd-font' if OS.mac?
cask 'font-jetbrains-mono-nerd-font' if OS.mac?
cask 'font-jetbrains-mono' if OS.mac?
cask 'font-juliamono' if OS.mac?
cask 'font-maple-mono-nf' if OS.mac?
cask 'font-monaspace' if OS.mac?
cask 'font-monaspace-nf' if OS.mac?
cask 'font-nunito' if OS.mac?
cask 'font-open-sans' if OS.mac?
cask 'font-source-code-pro' if OS.mac?
cask 'font-source-code-pro-for-powerline' if OS.mac?
cask 'font-sauce-code-pro-nerd-font' if OS.mac?
cask 'font-dejavu' if OS.mac?
cask 'font-liberation' if OS.mac?
cask 'font-symbols-only-nerd-font' if OS.mac?

# Mac App Store
brew 'mas' if OS.mac?
mas 'PDFGear: PDF Editor & Reader', id: 6469021132 if OS.mac?
mas 'Pixelmator Pro', id: 1289583905 if OS.mac?
mas 'Xcode', id: 497799835 if OS.mac?
