;;; $DOOMDIR/config.el -*- lexical-binding: t; -*-

;; Place your private configuration here! Remember, you do not need to run 'doom
;; sync' after modifying this file!


;; Some functionality uses this to identify you, e.g. GPG configuration, email
;; clients, file templates and snippets. It is optional.
;; (setq user-full-name "John Doe"
;;       user-mail-address "john@doe.com")

;; Doom exposes five (optional) variables for controlling fonts in Doom:
;;
;; - `doom-font' -- the primary font to use
;; - `doom-variable-pitch-font' -- a non-monospace font (where applicable)
;; - `doom-big-font' -- used for `doom-big-font-mode'; use this for
;;   presentations or streaming.
;; - `doom-symbol-font' -- for symbols
;; - `doom-serif-font' -- for the `fixed-pitch-serif' face
;;
;; See 'C-h v doom-font' for documentation and more examples of what they
;; accept. For example:
;;
;;(setq doom-font (font-spec :family "Fira Code" :size 12 :weight 'semi-light)
;;      doom-variable-pitch-font (font-spec :family "Fira Sans" :size 13))

;; Typography
(setq doom-font (font-spec :family "Maple Mono NF" :size 15)
      doom-big-font (font-spec :family "Maple Mono NF" :size 24)
      doom-variable-pitch-font (font-spec :family "Maple Mono NF" :size 16)
      doom-unicode-font (font-spec :family "Maple Mono NF" :size 15))

;; If you or Emacs can't find your font, use 'M-x describe-font' to look them
;; up, `M-x eval-region' to execute elisp code, and 'M-x doom/reload-font' to
;; refresh your font settings. If Emacs still can't find your font, it likely
;; wasn't installed correctly. Font issues are rarely Doom issues!

;; There are two ways to load a theme. Both assume the theme is installed and
;; available. You can either set `doom-theme' or manually load a theme with the
;; `load-theme' function. This is the default:
;; (setq doom-theme 'doom-one)
;; Specify both a dark and light theme, like so and Doom will choose which one
;; to load based on your system light/dark setting:
;;
;;   (setq doom-theme '(doom-one   . doom-one-light))   ; (DARK . LIGHT)
;;
;; If you want more pro-active theme switching based on OS light/dark mode, look
;; up the `auto-dark' package.

(setq catppuccin-flavor 'frappe
      doom-theme 'catppuccin)

;; This determines the style of line numbers in effect. If set to `nil', line
;; numbers are disabled. For relative line numbers, set this to `relative'.
(setq display-line-numbers-type 'relative
      display-line-numbers-current-absolute t)

;; If you use `org' and don't want your org files in the default location below,
;; change `org-directory'. It must be set before org loads!
(setq org-directory "~/org/")


;; Highlight matching brackets
(show-paren-mode 1)
(setq show-paren-delay 0
      show-paren-style 'parenthesis)

;; Colour-code nested brackets
(use-package! rainbow-delimiters
  :hook (prog-mode . rainbow-delimiters-mode))

;; Disable blinking cursor
(blink-cursor-mode -1)

;; Disable audible bell
(setq ring-bell-function #'ignore)

;;; Modeline
(setq doom-modeline-height 30
      doom-modeline-bar-width 4
      doom-modeline-icon t
      doom-modeline-buffer-file-name-style 'truncate-upto-project
      doom-modeline-major-mode-icon t
      doom-modeline-major-mode-color-icon t
      doom-modeline-buffer-state-icon t
      doom-modeline-buffer-modification-icon t
      doom-modeline-vcs-max-length 20)

;;; File explorer
(after! treemacs
  (setq treemacs-width 32
        treemacs-is-never-other-window t
        treemacs-show-hidden-files t
        treemacs-indentation 2))

;;; Scrolling
(setq scroll-margin 5
      scroll-conservatively 101
      scroll-preserve-screen-position t
      mouse-wheel-scroll-amount '(2 ((shift) . 1))
      mouse-wheel-progressive-speed nil)

;;; macOS
(when (eq system-type 'darwin)
  (add-to-list 'default-frame-alist '(ns-appearance . dark))
  (add-to-list 'default-frame-alist '(ns-transparent-titlebar . t)))

(after! projectile
  (setq projectile-project-search-path
        '(("~/Projects" . 2))))

;; Whenever you reconfigure a package, make sure to wrap your config in an
;; `with-eval-after-load' block, otherwise Doom's defaults may override your
;; settings. E.g.
;;
;;   (with-eval-after-load 'PACKAGE
;;     (setq x y))
;;
;; The exceptions to this rule:
;;
;;   - Setting file/directory variables (like `org-directory')
;;   - Setting variables which explicitly tell you to set them before their
;;     package is loaded (see 'C-h v VARIABLE' to look them up).
;;   - Setting doom variables (which start with 'doom-' or '+').
;;
;; Here are some additional functions/macros that will help you configure Doom.
;;
;; - `load!' for loading external *.el files relative to this one
;; - `add-load-path!' for adding directories to the `load-path', relative to
;;   this file. Emacs searches the `load-path' when you load packages with
;;   `require' or `use-package'.
;; - `map!' for binding new keys
;;
;; To get information about any of these functions/macros, move the cursor over
;; the highlighted symbol at press 'K' (non-evil users must press 'C-c c k').
;; This will open documentation for it, including demos of how they are used.
;; Alternatively, use `C-h o' to look up a symbol (functions, variables, faces,
;; etc).
;;
;; You can also try 'gd' (or 'C-c c d') to jump to their definition and see how
;; they are implemented.
;;
;; Enable resizing the mac window
(setq frame-resize-pixelwise t)
(setq window-resize-pixelwise t)

;; Fill the available desktop on startup
(add-to-list 'initial-frame-alist '(fullscreen . maximized))

;; Doom's GraphQL module can start Eglot, but Eglot does not list this server.
(after! eglot
  (add-to-list 'eglot-server-programs
               '((graphql-mode graphql-ts-mode) . ("graphql-lsp" "server" "--method" "stream"))))

;;; Spell checking

(setq ispell-program-name "aspell"
      ispell-dictionary "en_GB"
      ispell-extra-args '("--sug-mode=ultra"
                          "--run-together"))
