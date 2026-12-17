#!/bin/bash
# 在 Mac 上編出 RMTweak.dylib（需要 Xcode，不需要 Theos）
set -e
xcrun --sdk iphoneos clang \
  -arch arm64 -miphoneos-version-min=15.0 \
  -dynamiclib -fobjc-arc -O2 \
  -framework UIKit -framework Foundation -framework CoreGraphics \
  -framework QuartzCore -framework AVFoundation \
  -install_name @executable_path/RMTweak.dylib \
  RMTweak.m RMHooks.m RMDownload.m \
  -o RMTweak.dylib
codesign -f -s - RMTweak.dylib
file RMTweak.dylib
