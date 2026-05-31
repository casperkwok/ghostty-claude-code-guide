# ~/.zshrc 关键片段
# 演示如何把 Oh My Zsh + kali-zsh-theme + 插件 + yazi 串起来。
# 把需要的部分合并进你自己的 ~/.zshrc 即可。

# ---------- Oh My Zsh ----------
export ZSH="$HOME/.oh-my-zsh"

# 使用 kali-zsh-theme（先把 kali.zsh-theme 放进 custom/themes/）
ZSH_THEME="kali"

# 插件：git 常用别名 + 自动补全建议
plugins=(
  git
  zsh-autosuggestions
)

source "$ZSH/oh-my-zsh.sh"

# ---------- 插件（Homebrew 安装的，需手动 source）----------
# brew install zsh-autosuggestions zsh-syntax-highlighting
source "$(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
# zsh-syntax-highlighting 必须放在最后 source
source "$(brew --prefix)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"

# ---------- yazi：用 `y` 打开，退出时把所在目录带回 shell ----------
function y() {
  local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
  yazi "$@" --cwd-file="$tmp"
  IFS= read -r -d '' cwd < "$tmp"
  [ -n "$cwd" ] && [ "$cwd" != "$PWD" ] && builtin cd -- "$cwd"
  rm -f -- "$tmp"
}
