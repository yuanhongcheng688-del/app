#!/bin/bash

echo "🚀 松柏 App - 构建环境安装脚本"
echo "================================"
echo ""

# 检查 Homebrew
if ! command -v brew &> /dev/null; then
    echo "📦 正在安装 Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    
    # 添加 Homebrew 到 PATH
    if [ -f "/opt/homebrew/bin/brew" ]; then
        eval "$(/opt/homebrew/bin/brew shellenv)"
    elif [ -f "/usr/local/bin/brew" ]; then
        eval "$(/usr/local/bin/brew shellenv)"
    fi
else
    echo "✅ Homebrew 已安装"
fi

echo ""
echo "☕ 正在安装 Java JDK 17..."
brew install openjdk@17

# 设置 JAVA_HOME
JAVA_HOME_PATH=$(brew --prefix openjdk@17)
echo ""
echo "📝 请将以下内容添加到 ~/.zshrc 文件中："
echo "export JAVA_HOME=\"$JAVA_HOME_PATH\""
echo "export PATH=\"\$JAVA_HOME/bin:\$PATH\""
echo ""

echo "📱 接下来需要安装 Android Studio："
echo "1. 访问：https://developer.android.com/studio"
echo "2. 下载并安装 Android Studio"
echo "3. 打开 Android Studio，安装 Android SDK"
echo "4. 配置环境变量（可选）："
echo "   export ANDROID_HOME=\$HOME/Library/Android/sdk"
echo "   export PATH=\$PATH:\$ANDROID_HOME/platform-tools"
echo ""
echo "✅ 安装完成后，运行以下命令构建 APK："
echo "   npm run cap:sync"
echo "   cd android && ./gradlew assembleDebug"
echo ""

