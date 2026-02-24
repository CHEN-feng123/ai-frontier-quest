#!/bin/bash
echo "启动 CCOS v0.1..."
echo "当前模式: 增强对话管理"

cd "$(dirname "$0")"

# 检查Python依赖
echo "检查依赖..."
pip install -q numpy matplotlib 2>/dev/null || echo "安装numpy/matplotlib中..."

# 启动CCOS
python -c "
import sys
sys.path.insert(0, 'core')
from cli_interface import CCOS_CLI

print('='*60)
print('🌌 意识协同操作系统 (CCOS) v0.1')
print('='*60)
print('系统已就绪。输入您的宇宙直觉，或使用/help查看命令')
print()

cli = CCOS_CLI()
cli.run()
"
