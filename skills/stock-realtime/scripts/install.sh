#!/bin/bash

# Stock Realtime Skill 安装脚本
# 版本: 1.0.0

set -e

SKILL_NAME="stock-realtime"
VERSION="1.0.0"
INSTALL_DIR="/usr/local/bin"
SKILL_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

show_banner() {
    echo "📈 Stock Realtime Skill 安装程序"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "🌟 无需API密钥的实时股票查询工具"
    echo "🔗 GitHub: https://github.com/huangyixing520-tech/stock-realtime-skill"
    echo ""
}

check_dependencies() {
    echo "🔍 检查系统依赖..."
    
    local missing_deps=()
    
    # 检查curl
    if ! command -v curl &> /dev/null; then
        missing_deps+=("curl")
    fi
    
    # 检查iconv
    if ! command -v iconv &> /dev/null; then
        missing_deps+=("iconv (通常包含在glibc中)")
    fi
    
    # 检查bc
    if ! command -v bc &> /dev/null; then
        missing_deps+=("bc")
    fi
    
    if [ ${#missing_deps[@]} -gt 0 ]; then
        echo "❌ 缺少以下依赖:"
        for dep in "${missing_deps[@]}"; do
            echo "  • $dep"
        done
        echo ""
        echo "📦 安装方法:"
        echo "  Ubuntu/Debian: sudo apt-get update && sudo apt-get install curl bc"
        echo "  CentOS/RHEL:   sudo yum install curl bc"
        echo "  macOS:         brew install curl"
        echo ""
        return 1
    fi
    
    echo "✅ 所有依赖已满足"
    echo ""
}

install_skill() {
    echo "📦 安装 $SKILL_NAME v$VERSION..."
    
    # 复制主程序
    echo "  📁 复制主程序到 $INSTALL_DIR/$SKILL_NAME"
    sudo cp "$SKILL_DIR/bin/$SKILL_NAME" "$INSTALL_DIR/$SKILL_NAME"
    sudo chmod +x "$INSTALL_DIR/$SKILL_NAME"
    
    # 创建符号链接（可选）
    if [ ! -f "$INSTALL_DIR/stock" ]; then
        echo "  🔗 创建快捷方式: stock -> $SKILL_NAME"
        sudo ln -sf "$INSTALL_DIR/$SKILL_NAME" "$INSTALL_DIR/stock"
    fi
    
    echo "✅ 安装完成"
    echo ""
}

setup_environment() {
    echo "⚙️  环境配置..."
    
    # 检查是否在PATH中
    if [[ ":$PATH:" != *":$INSTALL_DIR:"* ]]; then
        echo "⚠️  注意: $INSTALL_DIR 不在PATH环境变量中"
        echo ""
        echo "📝 请将以下行添加到你的shell配置文件中 (~/.bashrc, ~/.zshrc 等):"
        echo ""
        echo "  export PATH=\"\$PATH:$INSTALL_DIR\""
        echo ""
        echo "然后运行: source ~/.bashrc"
        echo ""
    else
        echo "✅ PATH配置正确"
    fi
    
    echo ""
}

verify_installation() {
    echo "🔧 验证安装..."
    
    if command -v "$SKILL_NAME" &> /dev/null; then
        echo "✅ $SKILL_NAME 命令可用"
        
        # 测试版本
        echo -n "  📊 版本检查: "
        "$SKILL_NAME" --version | head -1
    else
        echo "❌ $SKILL_NAME 命令未找到"
        echo "  请确保 $INSTALL_DIR 在PATH中"
        return 1
    fi
    
    echo ""
}

show_examples() {
    echo "🚀 使用示例:"
    echo ""
    echo "1. 查询单只股票:"
    echo "   $ $SKILL_NAME 600519"
    echo ""
    echo "2. 批量查询:"
    echo "   $ $SKILL_NAME -m 600519,000001,300750"
    echo ""
    echo "3. 查看帮助:"
    echo "   $ $SKILL_NAME -h"
    echo ""
    echo "4. 查看版本:"
    echo "   $ $SKILL_NAME -v"
    echo ""
    echo "5. 使用快捷命令:"
    echo "   $ stock 600519"
    echo ""
}

show_success() {
    echo "🎉 安装成功！"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo ""
    echo "📈 Stock Realtime Skill 已准备就绪"
    echo ""
    echo "🌟 核心亮点:"
    echo "  • 无需API密钥，零配置使用"
    echo "  • 实时A股数据查询"
    echo "  • 支持批量操作"
    echo "  • 彩色可视化输出"
    echo ""
    echo "🔗 相关链接:"
    echo "  • GitHub: https://github.com/huangyixing520-tech/stock-realtime-skill"
    echo "  • 问题反馈: GitHub Issues"
    echo ""
    echo "🙏 感谢使用！开始查询你的第一只股票吧！"
    echo ""
}

main() {
    show_banner
    
    # 检查root权限
    if [ "$EUID" -ne 0 ]; then
        echo "⚠️  需要root权限进行安装"
        echo "  请使用: sudo $0"
        echo ""
        exit 1
    fi
    
    # 检查依赖
    if ! check_dependencies; then
        exit 1
    fi
    
    # 安装
    install_skill
    
    # 环境配置
    setup_environment
    
    # 验证
    if ! verify_installation; then
        exit 1
    fi
    
    # 显示示例
    show_examples
    
    # 显示成功信息
    show_success
}

# 运行主程序
main "$@"