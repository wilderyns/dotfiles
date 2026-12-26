# Dotfiles

These are my dotfiles for macOS and Fedora. I use chezmoi to put the same shell,
editor and development setup on each machine, with a few platform-specific
packages underneath. I use Doom Emacs, AstroNvim and Zed.

## New machine

Install [chezmoi](https://www.chezmoi.io/install/) and make Git and curl available.
On a Mac, install Apple's Command Line Tools first with `xcode-select --install`
if they are missing. Homebrew bootstraps on the first apply and may need a
password in a real terminal. The Mac App Store entries need me to sign in first.

```sh
chezmoi init --apply wilderyns
```

Start a fresh Zsh session afterwards. To make Zsh the login shell, check that
`command -v zsh` is listed in `/etc/shells`, then run
`chsh -s "$(command -v zsh)"`. I do this manually on each machine.

- **macOS** uses Homebrew on Apple Silicon and Intel. Most tools have packages
  for both. For an older macOS release, check the Emacs Plus cask compatibility
  and use the upstream formula if the cask does not support that OS.
- **Fedora Workstation** uses DNF and system Flathub. The native package step
  needs sudo. It also configures the third-party repositories for my desktop
  apps. Docker Engine and Podman are managed separately. Run `fedora-media`
  if you want the RPM Fusion codecs and archive tools. Review the FFmpeg
  swap before accepting it.
- **Fedora Atomic and Bazzite** use user Flatpaks and fonts on the host. The
  bootstrap skips DNF and RPM layering, and installs mise and Node on the host.
  For the full development toolchain use a Fedora Toolbox or Distrobox. Install
  the packages in `dot_config/dotfiles/fedora-build-packages.txt` inside the
  container, then run `dots-repair mise` there. If sharing a home between host
  and container, give the container its own `MISE_DATA_DIR` if binaries built
  inside it need libraries that aren't on the host. Host graphical Emacs and
  ripgrep are prerequisites for `dots-repair doom`. Use the image's recommended
  route to install them, or run Emacs and Doom inside the container. If the host
  lacks Zsh, run your shell in the development container or add Zsh deliberately.
  [Bazzite software setup](https://docs.bazzite.gg/Installing_and_Managing_Software/)

## What does what

| Owner | What I put there | Where I edit it |
| --- | --- | --- |
| Homebrew | macOS apps and fonts, Emacs Plus, native libraries and build tools, Zsh, tmux, Starship, fzf, zoxide, fd, ripgrep, PostgreSQL, MySQL, Redis, Keychain credential helper | `Brewfile` |
| DNF | Fedora desktop and shell packages, Emacs PGTK, native libraries, ripgrep, fd, tmux and PostgreSQL client/build tools | `dot_config/dotfiles/dnf-packages.txt`, `fedora-build-packages.txt` |
| Flatpak | Fedora desktop apps from Flathub | `dot_config/dotfiles/flatpaks.txt` |
| mise | Runtimes and SDKs, Neovim, development CLIs, language tools, Docker CLI/Compose/Buildx/Colima/Lima on macOS, and publishing tools | `dot_config/mise/config.toml` |
| npm | Shared Prettier and plugins, js-beautify, Stylelint and TypeScript tooling | `dot_local/share/node-tools/{package.json,package-lock.json}` |
| Doom | Emacs modules and packages | `dot_config/doom/{init,config,packages}.el` |
| Other | Official mise and Oh My Zsh installers, Starship and Zed installers on Linux, Fedora user fonts | `.chezmoiscripts/` and `dot_config/dotfiles/nerd-fonts.txt` |

`dot_config/` contains app settings for Ghostty, Neovim, Doom and Zed, along
with Linux settings and the shared shell environment. `dot_local/` contains my
small command wrappers and Node manifests. `.chezmoiscripts/` runs native
bootstrap before files are applied and installs the tools that use those files
afterwards. The numeric prefixes show the order within each phase.
Manifest hashes rerun the corresponding step when I edit what it installs.

## Working on the dotfiles

```sh
dots               # cd to the source checkout
dots nvim          # open the source checkout in my editor
dots diff          # preview the changes from source to home
dots apply         # apply the local source state
dots update        # pull the configured remote and apply it
dots push          # review home edits, then commit and push
```

I edit templates in the source checkout. For regular managed files I also edit
the installed copy and use `chezmoi re-add <path>` to bring it back. `dots push`
shows local edits for review and asks before importing them. It then shows the
working tree and asks for a commit message. I can skip a file to keep its local
edit. I check `dots diff` before pulling or applying if I've been editing both
copies.

### Adding, changing or removing software

- **Mac app, font, build library or system dependency**. Edit `Brewfile` and run
  `dots apply`. A third-party item that needs trust should use its fully
  qualified name and `trusted: true` on the item itself.
- **Fedora system package**. Edit the DNF list, or the build manifest for a
  compiler/header. On Atomic hosts, put build dependencies in the development
  container.
- **Fedora desktop app**. Add its Flathub app ID to the Flatpak list. Flatpaks
  update through the desktop updater or `flatpak update`.
- **Shared development tool**. Edit `dot_config/mise/config.toml`. Find a tool
  with `mise registry <name>` or choose its explicit backend. Set a version in
  a project's own `mise.toml` to override the global default. Run `dots apply`
  after changing the global file. Run `mise upgrade` when I want newer versions
  of the tools with moving selectors.
- **Removing an entry**. Removing a line stops future provisioning. It does not
  uninstall a working copy on other machines. Review dependants and uninstall
  only the item I intend to remove. For Homebrew, start with
  `brew uses --installed <formula>`; for DNF or Flatpak review the proposed
  transaction before confirming. I leave database directories and container
  state alone.

### Shell, Android and PostgreSQL

The shared environment makes the Doom CLI, default Node tools, user executables,
Android components and Linux/macOS package commands available to login shells
and scripts. Interactive Zsh activates mise before Oh My Zsh completions and
then starts fzf, zoxide and Starship. Plain `emacs` opens the app bundle on
macOS. `emacs -nw` stays in the terminal. Open a fresh shell after changing the
Zsh startup files.

The Android SDK defaults to `~/Library/Android/sdk` on macOS and
`~/Android/Sdk` on Linux. Override it with `MISE_ANDROID_HOME`. After accepting
Google's licenses, install components using the SDK tools:

```sh
sdkmanager --sdk_root="$ANDROID_HOME" --licenses
mise run android-components
```

Set `ANDROID_NDK_VERSION` when a project needs a particular revision.
On Linux Arm, use a supported x86-64 development environment for these
prebuilt Flutter and Android SDK tools. Flutter projects can pick their own
Flutter or Java version. For Flutter Linux desktop builds on conventional
Fedora, install the native GTK build tools when needed:

```sh
sudo dnf install clang cmake ninja-build pkgconf-pkg-config gtk3-devel
```

On macOS I can use the Homebrew `libpq` clients or the existing Postgres.app
client. On Fedora the native PostgreSQL client is installed with the build
dependencies. Database services, data, and project migrations are separate.
PHP is built by mise against the native libraries. If it was built before the
PostgreSQL headers were available, rebuild it explicitly with
`mise install --force php@8.5` and check `php -m` for `pdo_pgsql`.
Composer is available from the PHP backend and through the explicit Composer
2 entry. Projects keep their libraries in their own Composer manifests.

### Shared Node tools

`node-tools` runs npm in `~/.local/share/node-tools`. For example:

```sh
node-tools install --save-dev <package>
node-tools uninstall <package>
chezmoi re-add ~/.local/share/node-tools/package.json ~/.local/share/node-tools/package-lock.json
dots apply
```

Both manifests are tracked. The install hook runs `npm ci` from that directory
with Node from mise. This keeps npm manifests and `node_modules` out of
`$HOME` itself so Projectile does not treat my entire home as a project.

`prettier` uses the project version when it can resolve one from the working
directory. Otherwise it uses the shared version and resolves the PHP, Twig and
SQL plugin paths from the shared install. A project configuration can supply
its own plugins and preferences. Use `dots-repair node` after changing Node
versions or if the shared install is missing.

### Doom, Neovim and Zed

The private Doom files live in `~/.config/doom`. The bootstrap checks for the
upstream checkout in `${XDG_CONFIG_HOME:-$HOME/.config}/emacs` and clones it if
needed. It installs or syncs packages using the private config already applied
by chezmoi. The generated environment is local and includes stable mise shims,
the Node tools and native commands. My module list is in `init.el`.

- Edit `init.el` to enable/disable a module or `packages.el` to add/remove a
  package. Apply it with `dots apply` and restart Emacs. The hook runs the sync
  and doctor for those changes.
- For `config.el` changes, apply the file and restart Emacs or reload the
  configuration as appropriate. A package sync isn't needed for normal
  settings changes.
- For intentional private files, add the specific file with `chezmoi add`.
  Keep upstream files, history, generated caches and the environment snapshot
  outside the dotfiles. Use `dots-repair doom` after changing the environment.
- I use Catppuccin Frappé, Maple Mono NF and Symbols Nerd Font Mono. If Symbola
  is missing, the bootstrap uses Debian's checksum-verified Symbola 2.60 font.
  The [font licence](https://metadata.ftp-master.debian.org/changelogs/main/t/ttf-ancient-fonts/ttf-ancient-fonts_2.60-2_copyright)
  permits redistribution. Without `ar`, extract it separately and put
  `Symbola_hint.ttf` in `~/Library/Fonts` or `~/.local/share/fonts`.
- pipenv and nosetests are optional for this setup. I use pytest. Ghostel only
  needs Zig when building from source.
- For Neovim or Zed settings, edit the source files and apply, or re-add the
  changed managed files. Review Neovim's lockfile when deliberately updating
  plugins. Leave editor caches and downloads out of chezmoi.

### Containers

On macOS I use the mise Docker CLI with Colima and Lima. Start a new VM with
`colima start` when I want one. The plugin hook links Compose and Buildx to
mise shims. It can replace the old Homebrew links from this repo and keeps any
other plugin I installed separately. It leaves the active context and Docker
data alone.

On Fedora I use the Docker or Podman installation already present. For a new
machine, install or enable the runtime only if needed and follow its upstream
instructions. With Podman I run `podman` directly; Docker-specific clients may
need a compatible socket and their own per-tool configuration. The bootstrap
doesn't start a runtime or change a context.

Check `docker context show`, `docker compose version`, and
`docker buildx version`. If Dockhand is wanted, run this deliberately on a
machine with a running Docker engine:

```sh
docker compose -f ~/containers/dockhand.yaml up -d
```

Open `http://127.0.0.1:3000` on that host and choose **Unix Socket** when adding
it. The Compose file manages the Dockhand volume.

### iCloud on Fedora

The optional rclone user service expects a local remote named `icloud`. Run
`rclone config` locally, test a read-only mount, then use
`systemctl --user enable --now rclone-icloud.service` if I want the automatic
mount. The rclone credentials stay outside this repository. Apple may require
`rclone reconnect icloud:` periodically.

## Repair and check

A failed apply can be retried after fixing the error. If a package or generated
file disappeared with no manifest change, run the relevant step directly:

```sh
dots-repair native
dots-repair mise
dots-repair node
dots-repair docker
dots-repair doom
dots-repair fonts
```

Use only the steps that need repair. On macOS, use `native` for fonts from
the Brewfile and `fonts` for Symbola. Useful checks before and after applying:

```sh
chezmoi status
chezmoi apply --dry-run --verbose
dots apply
mise doctor
mise ls --current
node-tools ls --depth=0
doom doctor
```

For a missing command, use `type -a <command>` to see which manager is winning.
For a graphical Emacs issue, try `emacs -nw` to check the configuration inside
the terminal and `open -a Emacs` on macOS to test the GUI launcher. If a
Homebrew package fails to build, check the Xcode Command Line Tools first.
