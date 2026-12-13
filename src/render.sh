#!/bin/sh
# 重新渲染横幅：字体取自 code/tianda-home 的 node_modules（@fontsource），先在那里 pnpm install
cd "$(dirname "$0")"
"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" --headless=new --disable-gpu \
  --allow-file-access-from-files --hide-scrollbars --force-device-scale-factor=2 \
  --window-size=1280,400 --virtual-time-budget=3000 --screenshot=../assets/banner.png "file://$PWD/banner.html"
