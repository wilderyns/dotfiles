# Shared by Zsh and the non-interactive bootstrap hooks.
dotfiles_prepend_path() {
    [ -d "$1" ] || return 0
    case ":${PATH-}:" in
        *":$1:"*) ;;
        *) PATH="$1${PATH:+:$PATH}" ;;
    esac
}

# chezmoi keeps the managed file in ~/.config. Respect an explicit mise override
# or an existing XDG config when a machine uses a different config directory.
if [ -n "${XDG_CONFIG_HOME:-}" ] && [ "$XDG_CONFIG_HOME" != "$HOME/.config" ] &&
   [ -z "${MISE_GLOBAL_CONFIG_FILE:-}" ] && [ ! -e "$XDG_CONFIG_HOME/mise/config.toml" ] &&
   [ -r "$HOME/.config/mise/config.toml" ]; then
    MISE_GLOBAL_CONFIG_FILE="$HOME/.config/mise/config.toml"
    export MISE_GLOBAL_CONFIG_FILE
fi

NODE_TOOLS_HOME="$HOME/.local/share/node-tools"
export NODE_TOOLS_HOME
dotfiles_prepend_path "$NODE_TOOLS_HOME/node_modules/.bin"
dotfiles_prepend_path "${XDG_CONFIG_HOME:-$HOME/.config}/emacs/bin"

case "$(uname -s)" in
    Darwin)
        if [ -z "${HOMEBREW_PREFIX:-}" ]; then
            case "$(uname -m)" in
                arm64) HOMEBREW_PREFIX=/opt/homebrew ;;
                *) HOMEBREW_PREFIX=/usr/local ;;
            esac
            if [ ! -x "$HOMEBREW_PREFIX/bin/brew" ]; then
                if [ -x /opt/homebrew/bin/brew ]; then
                    HOMEBREW_PREFIX=/opt/homebrew
                elif [ -x /usr/local/bin/brew ]; then
                    HOMEBREW_PREFIX=/usr/local
                fi
            fi
        fi
        export HOMEBREW_PREFIX
        dotfiles_prepend_path "$HOMEBREW_PREFIX/sbin"
        dotfiles_prepend_path "$HOMEBREW_PREFIX/bin"
        dotfiles_prepend_path "$HOMEBREW_PREFIX/opt/libpq/bin"
        dotfiles_prepend_path /Applications/Postgres.app/Contents/Versions/latest/bin
        ANDROID_HOME="${MISE_ANDROID_HOME:-${ANDROID_HOME:-$HOME/Library/Android/sdk}}"
        ;;
    Linux)
        ANDROID_HOME="${MISE_ANDROID_HOME:-${ANDROID_HOME:-$HOME/Android/Sdk}}"
        ;;
esac

if [ -n "${ANDROID_HOME:-}" ]; then
    ANDROID_SDK_ROOT="$ANDROID_HOME"
    export ANDROID_HOME ANDROID_SDK_ROOT
    dotfiles_prepend_path "$ANDROID_HOME/emulator"
    dotfiles_prepend_path "$ANDROID_HOME/platform-tools"
    dotfiles_prepend_path "$ANDROID_HOME/cmdline-tools/latest/bin"
fi

dotfiles_prepend_path "$HOME/.local/bin"
export PATH
