# ~/dotfiles/configs/bash/.bashrc

# 自定义PS1（提示符）
export PS1='\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\$ '

# 常用别名
alias m='make'
alias v='vim'
alias dc='cd'
alias grep='grep --color=auto'

# 历史记录设置
export HISTSIZE=10000
export HISTFILESIZE=20000
export HISTCONTROL=ignoreboth

# 安全设置
umask 022

# 自定义路径
export PATH="$HOME/bin:$PATH"

# 欢迎信息
echo "Loaded custom bash configuration from dotfiles"
