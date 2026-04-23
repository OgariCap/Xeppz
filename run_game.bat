@echo off
setlocal

set "JAVAFX_LIB=C:\Program Files\Java\javafx-sdk-17.0.18\lib"

javac --module-path "%JAVAFX_LIB%" --add-modules javafx.controls,javafx.media,javafx.swing *.java
if errorlevel 1 (
    echo.
    echo Compile failed.
    pause
    exit /b 1
)

java --module-path "%JAVAFX_LIB%" --add-modules javafx.controls,javafx.media,javafx.swing MainFile
if errorlevel 1 (
    echo.
    echo Launch failed.
    pause
    exit /b 1
)
