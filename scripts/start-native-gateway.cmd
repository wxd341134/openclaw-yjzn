@echo off
setlocal
set "OPENCLAW_CONFIG_PATH=C:\Users\Administrator\.openclaw\openclaw-native-ui.json"
node "D:\Program Files\nodejs\node_global\node_modules\openclaw\dist\index.js" gateway --port 28789
