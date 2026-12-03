@echo off
setlocal
set "GTA=C:\Program Files (x86)\Steam\steamapps\common\Grand Theft Auto V"
set "OFF=C:\GTA_Mods_Off"

if not exist "%OFF%" mkdir "%OFF%"

:menu
cls
echo ==============================
echo        GTA V - Selector
echo ==============================
echo.
echo   [1] ONLINE   (quita los mods)
echo   [2] MODO HISTORIA  (vuelve a poner los mods)
echo   [3] Salir
echo.
choice /c 123 /n /m "Elegi una opcion (1-3): "

if errorlevel 3 goto fin
if errorlevel 2 goto campana
if errorlevel 1 goto online
goto menu

:online
echo.
echo Moviendo mods fuera del juego...
for %%F in (dinput8.dll xinput1_4.dll ScriptHookV.dll ScriptHookVDotNet.asi ScriptHookVDotNet2.dll ScriptHookVDotNet3.dll NativeTrainer.asi OpenIV.asi) do if exist "%GTA%\%%F" move "%GTA%\%%F" "%OFF%\"
if exist "%GTA%\scripts" move "%GTA%\scripts" "%OFF%\"
if exist "%GTA%\mods" move "%GTA%\mods" "%OFF%\"
if exist "%GTA%\plugins" move "%GTA%\plugins" "%OFF%\"
if exist "%GTA%\commandline.txt" del "%GTA%\commandline.txt"
echo.
echo Modo ONLINE listo.
goto fin

:campana
echo.
echo Devolviendo mods al juego...
move "%OFF%\*" "%GTA%\"
for /d %%D in ("%OFF%\*") do move "%%D" "%GTA%\"
> "%GTA%\commandline.txt" echo -nobattleye
>> "%GTA%\commandline.txt" echo -scOfflineOnly
echo.
echo Modo HISTORIA listo.

:fin
echo.
pause
endlocal