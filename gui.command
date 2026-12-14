#!/bin/sh
set -eu
cd "$(dirname "$0")"
case "$(uname -s)-$(uname -m)" in
  Darwin-arm64) platform=mac-aarch64 ;;
  Darwin-x86_64) platform=mac ;;
  Linux-x86_64) platform=linux ;;
  *) echo "Для этой платформы используйте java -jar expense-tracker.jar"; exit 1 ;;
esac
exec java --module-path "fx/$platform" --add-modules javafx.controls --enable-native-access=javafx.graphics -jar expense-tracker.jar --gui
