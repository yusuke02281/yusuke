#!/bin/bash
# スクショの保存先を指定フォルダに変更するスクリプト

set -e

DEFAULT_FOLDER="$HOME/Desktop/スクショ"

TARGET_FOLDER="${1:-$DEFAULT_FOLDER}"

TARGET_FOLDER="${TARGET_FOLDER/#\~/$HOME}"

mkdir -p "$TARGET_FOLDER"

defaults write com.apple.screencapture location "$TARGET_FOLDER"

killall SystemUIServer 2>/dev/null || true

echo "スクショの保存先を変更しました: $TARGET_FOLDER"
echo "次回から全てのスクショがそこに保存されます。"
