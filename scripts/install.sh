#!/bin/bash
# ~/dotfiles/scripts/install.sh

set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.. " &&pwd)"
BACKUP_DIR="$DOTFILES_DIR/backups/$(date +%Y%m%d_%H%M%S)"

echo " Starting dotfiles installation from $DOTFILES_DIR"

# 创建备份目录
mkdir -p "$BACKUP_DIR"

# 配置文件映射
declare -A config_map=(
    ["configs/bash/.bashrc"]="$HOME/.bashrc"
)

# 安装函数
install_config() {
	local target="$2"
	local source="$DOTFILES_DIR/$1"

	if [ ! -f $source ];then
		echo "source isn't here"
		return 1
	fi
	
	if [ -f $target ] | [ -L $target] ;then
		mv "$target" "$BACKUP_DIR/"
	fi
	
	ln -sf "$source" "$target"
}
# 安装所有配置
for source in "${!config_map[@]}"; do
    install_config "$source" "${config_map[$source]}"
done

