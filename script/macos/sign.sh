#!/bin/bash
APP_NAME="哔哩下载姬.app"
ENTITLEMENTS="DownKyi.entitlements"
SIGNING_IDENTITY="${MACOS_SIGNING_IDENTITY:-biao yao}" # 可通过环境变量覆盖，需与 Keychain Access 中的证书名称一致

find "$APP_NAME/Contents/MacOS/" -type f | while read -r file; do
  if file "$file" | grep -q "Mach-O"; then
    echo "[INFO] Signing $file"
    codesign --force --timestamp --options=runtime --entitlements "$ENTITLEMENTS" --sign "$SIGNING_IDENTITY" "$file"
  fi
done

echo "[INFO] Signing app file"

codesign --deep --force --timestamp --options=runtime --entitlements "$ENTITLEMENTS" --sign "$SIGNING_IDENTITY" "$APP_NAME"
