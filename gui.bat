@echo off
cd /d "%~dp0"
java --module-path fx\win --add-modules javafx.controls --enable-native-access=javafx.graphics -jar expense-tracker.jar --gui
if errorlevel 1 pause
