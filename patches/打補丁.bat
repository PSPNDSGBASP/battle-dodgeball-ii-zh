@echo off
chcp 65001 > nul
REM 打補丁工具（Battle Dodgeball II 漢化）
REM 需要 Python 3。請將「原版.sfc」放喺呢個目錄。
setlocal

echo.
echo   === Battle Dodgeball II 漢化補丁工具 ===
echo.
echo   請先將乾淨日版 ROM 改名做 battle_dodgeball_ii_jp.sfc 放喺呢個目錄。
echo   （大小必須係 1,572,864 bytes，CRC32 = 43d3f2b2）
echo.

if not exist "battle_dodgeball_ii_jp.sfc" (
  echo   [錯誤] 搵唔到 battle_dodgeball_ii_jp.sfc
  pause
  exit /b 1
)

echo   選擇語言：
echo     1 = 繁體中文 (ZH-TW v3.0)
echo     2 = 简体中文 (ZH-CN v1.3)
echo     3 = 粵語香港 (ZH-HK v1.5)
echo.
set /p choice="  選擇 [1-3]: "

if "%choice%"=="1" set PATCH=Battle_Dodge_Ball_II_ZH-TW_v3.0.ips&set OUT=battle_dodgeball_ii_tw.sfc
if "%choice%"=="2" set PATCH=Battle_Dodge_Ball_II_ZH-CN_v1.3.ips&set OUT=battle_dodgeball_ii_cn.sfc
if "%choice%"=="3" set PATCH=Battle_Dodge_Ball_II_ZH-HK_v1.5.ips&set OUT=battle_dodgeball_ii_hk.sfc

if "%PATCH%"=="" (
  echo   [錯誤] 選擇無效
  pause
  exit /b 1
)

echo.
python ips_tool.py apply "battle_dodgeball_ii_jp.sfc" "%PATCH%" "%OUT%"
if errorlevel 1 (
  echo   [錯誤] 打補丁失敗
  pause
  exit /b 1
)

echo.
echo   完成！漢化 ROM 已經喺 %OUT%
echo.
pause
