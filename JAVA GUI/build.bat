@echo off
title Study Group Organizer - Build Script
color 0A

echo ============================================
echo   Study Group Organizer - Build Script
echo   Group 3
echo ============================================
echo.

:: STEP 1: Check if Java is installed
echo [1/4] Checking Java installation...
java -version >nul 2>&1
if %errorlevel% neq 0 (
    color 0C
    echo ERROR: Java is not installed or not in PATH.
    echo Please install Java JDK 17+ from https://adoptium.net
    pause
    exit /b 1
)
echo       Java found!
echo.

:: STEP 2: Compile all .java files
echo [2/4] Compiling source files...
if exist out rmdir /s /q out
mkdir out

javac -encoding UTF-8 -d out *.java
if %errorlevel% neq 0 (
    color 0C
    echo ERROR: Compilation failed. Check your .java files for errors.
    pause
    exit /b 1
)
echo       Compilation successful!
echo.

:: STEP 3: Create the JAR file
echo [3/4] Creating JAR file...
if exist StudyGroupOrganizer.jar del StudyGroupOrganizer.jar

jar cfe StudyGroupOrganizer.jar Main -C out .
if %errorlevel% neq 0 (
    color 0C
    echo ERROR: JAR creation failed.
    pause
    exit /b 1
)
echo       JAR created successfully!
echo.

:: STEP 4: Package as installer - try msi first, fallback to app-image
echo [4/4] Packaging as Windows installer...
echo       This may take a minute, please wait...

if exist installer rmdir /s /q installer
mkdir installer

jpackage --input . --main-jar StudyGroupOrganizer.jar --dest installer --name "StudyGroupOrganizer" --app-version "1.0" --description "Study Group Organizer - Group 3" --vendor "Group 3" --win-shortcut --win-menu --win-dir-chooser --type msi

if %errorlevel% neq 0 (
    echo.
    echo   .msi needs WiX Toolset. Trying app-image instead...
    echo.

    if exist installer rmdir /s /q installer
    mkdir installer

    jpackage --input . --main-jar StudyGroupOrganizer.jar --dest installer --name "StudyGroupOrganizer" --app-version "1.0" --description "Study Group Organizer - Group 3" --vendor "Group 3" --type app-image

    if %errorlevel% neq 0 (
        color 0C
        echo.
        echo ============================================
        echo   Packaging failed - but JAR is ready!
        echo ============================================
        echo.
        echo   Share this file: StudyGroupOrganizer.jar
        echo   Run with: java -jar StudyGroupOrganizer.jar
        echo ============================================
        echo.
        pause
        exit /b 1
    )

    echo.
    color 0A
    echo ============================================
    echo   BUILD SUCCESSFUL! (Portable App)
    echo ============================================
    echo.
    echo   Your app is in: installer\StudyGroupOrganizer\
    echo.
    echo   TO SHARE WITH CLASSMATES:
    echo   1. Right-click the "installer" folder
    echo   2. Send to - Compressed (zip) folder
    echo   3. Upload that ZIP to Google Drive
    echo   4. Classmates unzip and run StudyGroupOrganizer.exe
    echo ============================================
    echo.
    pause
    exit /b 0
)

color 0A
echo.
echo ============================================
echo   BUILD SUCCESSFUL!
echo ============================================
echo.
echo   [JAR]  StudyGroupOrganizer.jar
echo   [MSI]  installer\StudyGroupOrganizer-1.0.msi
echo.
echo   Share the .msi with classmates!
echo   Upload it to Google Drive or GitHub.
echo ============================================
echo.
pause
