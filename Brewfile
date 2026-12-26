# macOS packages and applications
brew 'chezmoi'

# Runescape!
cask 'jagex' if OS.mac?

# Really good mac disk cleanup
brew 'mole' if OS.mac?

# Deskflow
tap 'deskflow/tap' if OS.mac?
cask 'deskflow' if OS.mac?

### Dev tools and languages ###
brew 'php'
cask 'jamovi' if OS.mac?

# Language runtimes and SDKs are managed in ~/.config/mise/config.toml.
# brew 'mise'
# We now install mise using their recommended: curl https://mise.run/zsh | sh

brew 'libpq'
brew 'wget'
brew 'rclone'
brew 'zsh'
brew 'starship'
brew 'hugo'
brew 'openvpn'
brew 'opentofu'
brew 'docker'
brew 'docker-buildx' if OS.mac?
brew 'docker-compose'
brew 'docker-credential-helper' if OS.mac?
brew 'colima' if OS.mac?
brew 'lazydocker'

# CocoaPods is also managed by Mise through its gem backend.
cask 'android-platform-tools' if OS.mac?
cask 'android-commandlinetools' if OS.mac?
cask 'android-ndk' if OS.mac?
cask 'zed' if OS.mac?

# Latex document preparation
brew 'pandoc'
brew 'tectonic'
brew 'typst'

# General dev stuff
brew "openssl@3"
brew "readline"
brew "sqlite3"
brew "xz"
brew "zlib"
brew "libyaml"
brew 'curl'
brew 'gnu-tar'
brew 'gzip'
# cask 'godot' if OS.mac?
brew 'neovim'
# Emacs Mac Port enables dynamic modules by default.
tap 'railwaycat/emacsmacport' if OS.mac?
brew 'railwaycat/emacsmacport/emacs-mac@29' if OS.mac?
# Neovim/Mason manages tree-sitter-cli and language servers such as vtsls.
brew 'git'
brew 'gh'
brew 'lazygit'
brew 'make'
brew 'just' if OS.mac?
brew 'telnet' if OS.mac?
brew 'gpg'
brew 'gawk'
brew 'mkcert'
brew 'ripgrep'
brew 'fd'
brew 'coreutils'

# Install the native macOS Codex application.
cask 'codex' if OS.mac?

# Web dev projects
brew 'mysql'
brew 'postgresql@18'
cask 'db-browser-for-sqlite' if OS.mac?
cask 'pgadmin4' if OS.mac?
brew 'redis'

brew 'yt-dlp'
brew 'watchman'

### Popular Mac apps ###
cask_args force: true if OS.mac?
cask '1password' if OS.mac?
cask '1password-cli' if OS.mac?
cask 'appcleaner'	if OS.mac?
cask 'balenaetcher'	if OS.mac?
cask 'chatgpt'	if OS.mac?
cask 'daisydisk'	if OS.mac?
cask 'discord'	if OS.mac?
cask 'cyberduck'	if OS.mac?
cask 'mongodb-compass' if OS.mac?
cask 'firefox'	if OS.mac?
cask 'gcloud-cli'	if OS.mac?
cask 'github' if OS.mac?
cask 'google-chrome'	if OS.mac?
# Moving away from Google Drive, never use it
# cask 'google-drive'	if OS.mac?
cask 'ghostty'	if OS.mac?
cask 'microsoft-teams'	if OS.mac?
cask 'moonlight'	if OS.mac?
cask 'obsidian'	if OS.mac?
cask 'bruno' if OS.mac?
cask 'libreoffice' if OS.mac? #replaced Microsoft Office
cask 'protonvpn'	if OS.mac?
cask 'runelite'   if OS.mac?
cask 'scrivener' if OS.mac?
cask 'steam'   if OS.mac?
cask 'syncthing-app'   if OS.mac?
cask 'the-unarchiver'   if OS.mac?
brew 'tailscale' if OS.mac?
cask 'tailscale-app' if OS.mac?
cask 'tunnelblick' if OS.mac?
cask 'vlc' if OS.mac?
cask 'whatsapp' if OS.mac?
cask 'windows-app'  if OS.mac?
cask 'utm' if OS.mac?
# cask 'typora' if OS.mac? Really like this but no bibliography support so Obsidian it is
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

# ### Just use Kali
# ### Pentesting and cybersecurity tools ###
# ## Network Testing
# brew 'nmap'
# brew 'tcpdump'
# brew 'wireshark'
# cask 'wireshark-app' if OS.mac?
# brew 'netcat'
#
# ## Web content discovery
# brew 'ffuf'
# brew 'feroxbuster'
# brew 'gobuster'
#
# ## Subdomains & OSINT
# brew 'subfinder'
# brew 'amass'
#
# ## Username OSINT
# brew 'sherlock'
#
# ## Web scanning
# brew 'nuclei'
# brew 'sqlmap'
#
# ## Interception
# cask 'burp-suite' if OS.mac?
#
# ## Password testing
# brew 'john'
# brew 'hydra'
#
# ## Tools
# brew 'cadaver'
# brew 'crunch'
# brew 'socat'
# brew 'macchanger' if OS.mac?

### App store apps that you can install with the 'mas' tool ###
### You'll need to sign in to the App Store first before running the script. ###
### Visit https://github.com/mas-cli/mas#-usage for more info. ###
brew 'mas' if OS.mac?
# mas '1Blocker', id: 1365531024
# mas '1Password', id: 1333542190
# mas 'DuckDuckGo Privacy Essentials', id: 1482920575
# mas 'GarageBand', id: 682658836
# mas 'iMovie', id: 408981434
# mas 'Keynote', id: 361285480
# mas 'Numbers', id: 361304891
# mas 'Pages', id: 361309726
mas 'PDFGear: PDF Editor & Reader', id: 6469021132 if OS.mac?
mas 'Pixelmator Pro', id: 1289583905 if OS.mac?
mas 'Xcode', id: 497799835 if OS.mac?
