@echo off
SETLOCAL

:: =========================
:: 1. 言語選択
:: =========================
:LANGSELECT
echo Select language / 言語を選択してください:
echo 1. English
echo 2. 日本語
set /p LANG_CHOICE=Enter number / 番号を入力: 

if "%LANG_CHOICE%"=="1" set LANG=EN
if "%LANG_CHOICE%"=="2" set LANG=JP
if not defined LANG (
    echo Invalid choice / 無効な選択です
    goto LANGSELECT
)

:: =========================
:: 2. Python チェック
:: =========================
where python >nul 2>nul
IF %ERRORLEVEL% NEQ 0 (
    if "%LANG%"=="EN" (
        echo Python not found. Please install Python first.
    ) else (
        echo Python が見つかりません。まず Python をインストールしてください。
    )
    pause
    exit /b
) ELSE (
    if "%LANG%"=="EN" (
        echo Python is found.
    ) else (
        echo Python が見つかりました。
    )
)

:: =========================
:: 3. 必要パッケージインストール
:: =========================
if "%LANG%"=="EN" (
    echo Installing required Python packages...
) else (
    echo 必要な Python パッケージをインストールしています...
)
python -m pip install --upgrade pip
python -m pip install PyQt5 requests

:: =========================
:: 4. 最新版 PythonWeb.py をダウンロード
:: =========================
SET PYWEB_PATH=%USERPROFILE%\Desktop\PythonWeb.py
if "%LANG%"=="EN" (
    echo Downloading PythonWeb.py to %PYWEB_PATH%...
) else (
    echo %PYWEB_PATH% に PythonWeb.py をダウンロード中...
)
powershell -Command "Invoke-WebRequest -Uri 'https://raw.githubusercontent.com/iaia2333-g/PythonWeb-Latest-version-/refs/heads/main/PythonWeb.py' -OutFile '%PYWEB_PATH%'"

:: =========================
:: 5. デスクトップにショートカット作成
:: =========================
SET SHORTCUT_PATH=%USERPROFILE%\Desktop\PythonWeb.lnk
powershell -Command "$WScriptShell = New-Object -ComObject WScript.Shell; $Shortcut = $WScriptShell.CreateShortcut('%SHORTCUT_PATH%'); $Shortcut.TargetPath = 'python.exe'; $Shortcut.Arguments = '\"%PYWEB_PATH%\"'; $Shortcut.WorkingDirectory = '%USERPROFILE%\Desktop'; $Shortcut.Save()"

:: =========================
:: 6. PythonWeb.py 実行
:: =========================
if "%LANG%"=="EN" (
    echo Starting PythonWeb...
) else (
    echo PythonWeb を起動しています...
)
start "" python "%PYWEB_PATH%"

pause
ENDLOCAL
