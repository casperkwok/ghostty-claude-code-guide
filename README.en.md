<div align="center">

# The Complete Guide to Ghostty + Claude Code

**Build a fast, modern, beautiful terminal workflow from scratch:**
**Ghostty · Claude Code · Oh My Zsh · kali-zsh-theme · yazi**

[简体中文](README.md) · **English**

![Ghostty](https://img.shields.io/badge/terminal-Ghostty-1d2021)
![Claude Code](https://img.shields.io/badge/AI-Claude%20Code-d97757)
![Shell](https://img.shields.io/badge/shell-zsh-1f9bdc?logo=zsh&logoColor=white)
![Platform](https://img.shields.io/badge/platform-macOS%20%7C%20Linux-lightgrey)
![License](https://img.shields.io/badge/license-MIT-green)

</div>

---

## Table of Contents

- [What you'll get](#what-youll-get)
- [Prerequisites](#prerequisites)
- [1. Install Ghostty](#1-install-ghostty)
- [2. Configure Ghostty](#2-configure-ghostty)
- [3. Install a Nerd Font](#3-install-a-nerd-font)
- [4. Set up Zsh + Oh My Zsh](#4-set-up-zsh--oh-my-zsh)
- [5. Apply the kali-zsh-theme](#5-apply-the-kali-zsh-theme)
- [6. Add two essential plugins](#6-add-two-essential-plugins)
- [7. Install the yazi file manager](#7-install-the-yazi-file-manager)
- [8. Install and integrate Claude Code](#8-install-and-integrate-claude-code)
- [9. A complete config example](#9-a-complete-config-example)
- [10. Troubleshooting](#10-troubleshooting)
- [Credits & License](#credits--license)

---

## What you'll get

After following this guide you'll have:

- **Ghostty** — a GPU-accelerated terminal by Mitchell Hashimoto (creator of HashiCorp / Vagrant). Fast startup, native splits, works great out of the box, and highly customizable.
- **Claude Code** — Anthropic's AI coding assistant that lives in your terminal; pairs smoothly with Ghostty's shell integration.
- **Oh My Zsh** — the de-facto zsh configuration framework with a rich plugin/theme ecosystem.
- **kali-zsh-theme** — Kali Linux's signature two-line prompt: clean, and shows path, privilege, and exit codes at a glance.
- **yazi** — a blazing-fast terminal file manager written in Rust; press `y` to enter, and your shell `cd`s to wherever you ended up.

The result is a **fast, stable, good-looking, AI-native** terminal workflow.

---

## Prerequisites

- macOS or Linux (Windows users can follow the zsh parts inside WSL2; Ghostty has no native Windows build yet)
- [Homebrew](https://brew.sh) installed:
  ```bash
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  ```

---

## 1. Install Ghostty

### macOS

```bash
brew install --cask ghostty
```

### Linux

Most distros provide official or community packages — see the download page: <https://ghostty.org/download>

### Verify

```bash
ghostty --version
```

A version number (e.g. `Ghostty 1.3.1`) means you're set. Open Ghostty — you already have a high-performance terminal working out of the box.

---

## 2. Configure Ghostty

Ghostty's config is a plain-text file that **hot-reloads without a restart**.

### Config file location

```
~/.config/ghostty/config
```

Create it if missing:

```bash
mkdir -p ~/.config/ghostty
touch ~/.config/ghostty/config
```

### Syntax

One `key = value` per line; `#` starts a comment:

```ini
font-family = "JetBrainsMono Nerd Font"
font-size = 14
theme = "Catppuccin Mocha"
background-opacity = 0.95
background-blur = true
```

### Most useful options

| Option | Purpose | Example |
|---|---|---|
| `font-family` | Font (use a Nerd Font) | `"JetBrainsMono Nerd Font"` |
| `font-size` | Font size | `14` |
| `theme` | Color theme | `"Catppuccin Mocha"` |
| `background-opacity` | Opacity 0–1 | `0.95` |
| `background-blur` | Frosted-glass blur | `true` |
| `window-padding-x/y` | Window padding | `12` |
| `cursor-style` | Cursor shape | `bar` / `block` |
| `copy-on-select` | Copy on select | `true` |
| `macos-option-as-alt` | Treat Option as Alt | `true` |
| `keybind` | Custom keybindings | see below |

### Browse all themes / fonts / options

```bash
ghostty +list-themes          # 463+ built-in themes, preview with arrows
ghostty +list-fonts           # list available fonts
ghostty +show-config --default --docs   # all options with docs
```

### Reload

After editing, press **`Cmd+Shift+,`** inside a Ghostty window to hot-reload (macOS), or just restart.

> 💡 This repo ships a ready-made config at [`config/ghostty`](config/ghostty) tuned for this guide.

---

## 3. Install a Nerd Font

kali-zsh-theme uses box-drawing characters `┌ └ ─` and `㉿`, and many tools render icon glyphs. Install a [Nerd Font](https://www.nerdfonts.com/) once and forget about it:

```bash
brew install --cask font-jetbrains-mono-nerd-font
# or: font-hack-nerd-font / font-fira-code-nerd-font / font-meslo-lg-nerd-font
```

Then point Ghostty at it:

```ini
font-family = "JetBrainsMono Nerd Font"
```

---

## 4. Set up Zsh + Oh My Zsh

macOS ships with zsh. Install Oh My Zsh:

```bash
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
```

It backs up your old `~/.zshrc` and writes a new one. The core lines:

```bash
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"     # we'll change this to kali next
plugins=(git)
source "$ZSH/oh-my-zsh.sh"
```

---

## 5. Apply the kali-zsh-theme

[kali-zsh-theme](https://github.com/casperkwok/kali-zsh-theme) packages Kali Linux's signature two-line prompt as an Oh My Zsh theme:

```
┌──(user㉿host)-[~/path]
└─$
```

**Install:**

```bash
curl -fsSL https://raw.githubusercontent.com/casperkwok/kali-zsh-theme/main/kali.zsh-theme \
  -o ~/.oh-my-zsh/custom/themes/kali.zsh-theme
```

**Enable** — edit `~/.zshrc`:

```bash
ZSH_THEME="kali"
```

Features: auto-red for root, smart path truncation, Python virtualenv detection, exit-code hints on failure. See that repo's README for details.

---

## 6. Add two essential plugins

The soul of the Kali terminal experience: **syntax highlighting** (commands turn green/red as you type) + **autosuggestions** (grey hints from history).

```bash
brew install zsh-syntax-highlighting zsh-autosuggestions
```

Add to the **end** of `~/.zshrc` (syntax-highlighting must be sourced last):

```bash
source "$(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
source "$(brew --prefix)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
```

> `zsh-autosuggestions` can alternatively go into Oh My Zsh's `plugins=(...)`. Pick one.

Run `source ~/.zshrc` to apply.

---

## 7. Install the yazi file manager

[yazi](https://yazi-rs.github.io/) is a blazing-fast terminal file manager in Rust, with image previews, fuzzy find, and batch ops.

```bash
brew install yazi
# Recommended preview/search dependencies:
brew install ffmpeg sevenzip jq poppler fd ripgrep fzf zoxide imagemagick
```

Run `yazi` to use it. But the real win is this **`y` function**: it enters the file manager and, on exit, `cd`s your shell to the last directory you were in. Add it to `~/.zshrc`:

```bash
function y() {
  local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
  yazi "$@" --cwd-file="$tmp"
  IFS= read -r -d '' cwd < "$tmp"
  [ -n "$cwd" ] && [ "$cwd" != "$PWD" ] && builtin cd -- "$cwd"
  rm -f -- "$tmp"
}
```

Now type `y`, browse anywhere, press `q` to quit, and your shell stays in that directory — far faster than repeated `cd`.

---

## 8. Install and integrate Claude Code

[Claude Code](https://claude.com/claude-code) is Anthropic's official terminal AI coding assistant.

### Install

```bash
npm install -g @anthropic-ai/claude-code
```

(Needs Node.js; `brew install node` if you don't have it.)

### Launch

In any project directory:

```bash
claude
```

Sign in on first run when prompted.

### The key Ghostty pairing: Shift+Enter for newlines

When composing multi-line input in Claude Code, you'll want **Shift+Enter to insert a newline and Enter to submit**. Run the built-in command:

```
/terminal-setup
```

It configures the keybinding for Ghostty automatically. If it doesn't take effect, add this to your Ghostty config manually:

```ini
keybind = shift+enter=text:\n
```

### Why Ghostty is great for Claude Code

- **Shell integration** (`shell-integration = detect`) lets Claude Code accurately track the working directory and command boundaries.
- **Native splits** (`Cmd+D`) — run Claude Code on one side, watch logs / run tests on the other, no tmux required.
- **GPU-accelerated rendering** — stays smooth even with Claude Code's long, streaming output.

---

## 9. A complete config example

Ready-to-use files in this repo:

- [`config/ghostty`](config/ghostty) — full Ghostty config (font / theme / transparency / split keybinds / Claude Code tweaks)
- [`config/zshrc-snippet.zsh`](config/zshrc-snippet.zsh) — key `.zshrc` snippet (Oh My Zsh + kali theme + plugins + yazi `y` function)

Drop in the Ghostty config in one line:

```bash
mkdir -p ~/.config/ghostty
curl -fsSL https://raw.githubusercontent.com/casperkwok/ghostty-claude-code-guide/main/config/ghostty \
  -o ~/.config/ghostty/config
```

Then merge the parts of `config/zshrc-snippet.zsh` you want into your `~/.zshrc` and run `source ~/.zshrc`.

---

## 10. Troubleshooting

<details>
<summary><b>㉿ or box-drawing chars show as boxes / garbage</b></summary>

Your font isn't a Nerd Font. Go back to [step 3](#3-install-a-nerd-font), install one, and set it via `font-family` in the Ghostty config.
</details>

<details>
<summary><b>Ghostty config changes do nothing</b></summary>

Press `Cmd+Shift+,` to reload, or restart Ghostty. Run `ghostty +show-config` to see what's actually in effect — Ghostty silently ignores misspelled keys.
</details>

<details>
<summary><b>zsh-syntax-highlighting isn't highlighting</b></summary>

Make sure its `source` line is the **last** thing in `~/.zshrc`, after all other plugins.
</details>

<details>
<summary><b>Shift+Enter still submits in Claude Code</b></summary>

Run `/terminal-setup` first; if that fails, add `keybind = shift+enter=text:\n` to the Ghostty config and reload.
</details>

<details>
<summary><b>Alt/Option shortcuts don't work on macOS</b></summary>

Add `macos-option-as-alt = true` to the Ghostty config.
</details>

<details>
<summary><b>yazi's `y` doesn't change directory on exit</b></summary>

Make sure you're using the `y` function (not bare `yazi`) and that it's been sourced (open a new terminal or `source ~/.zshrc`).
</details>

---

## Credits & License

- [Ghostty](https://ghostty.org) by Mitchell Hashimoto
- [Claude Code](https://claude.com/claude-code) by Anthropic
- [Oh My Zsh](https://ohmyz.sh)
- [yazi](https://yazi-rs.github.io)
- [kali-zsh-theme](https://github.com/casperkwok/kali-zsh-theme)

This guide is released under the [MIT](LICENSE) license. Upstream projects retain their own licenses.
