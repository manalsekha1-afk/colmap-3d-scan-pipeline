@echo off
title COLMAP 3D Leg Scanner (CPU Mode)
echo ===================================================
echo   COLMAP Automated 3D Reconstruction (CPU Mode)
echo ===================================================
echo.
set /p COLMAP_PATH="1. Path to COLMAP.bat [Press Enter for C:\COLMAP\COLMAP.bat]: "
if "%COLMAP_PATH%"=="" set COLMAP_PATH=C:\COLMAP\COLMAP.bat

set /p IMAGES="2. Path to photos [Press Enter for C:\LegScan\images]: "
if "%IMAGES%"=="" set IMAGES=C:\LegScan\images

set /p WORKSPACE="3. Path for output [Press Enter for C:\LegScan\Output_Auto]: "
if "%WORKSPACE%"=="" set WORKSPACE=C:\LegScan\Output_Auto

mkdir "%WORKSPACE%" 2>nul
mkdir "%WORKSPACE%\sparse" 2>nul

echo.
echo [Step 1/3] Finding tracking points in photos...
call "%COLMAP_PATH%" feature_extractor ^
  --database_path "%WORKSPACE%\database.db" ^
  --image_path "%IMAGES%" ^
  --SiftExtraction.use_gpu 0 ^
  --SiftExtraction.num_threads 4 ^
  --SiftExtraction.max_image_size 1600

echo.
echo [Step 2/3] Matching overlapping photos...
call "%COLMAP_PATH%" sequential_matcher ^
  --database_path "%WORKSPACE%\database.db" ^
  --SiftMatching.use_gpu 0 ^
  --SiftMatching.num_threads 4

echo.
echo [Step 3/3] Building 3D sparse model...
call "%COLMAP_PATH%" mapper ^
  --database_path "%WORKSPACE%\database.db" ^
  --image_path "%IMAGES%" ^
  --output_path "%WORKSPACE%\sparse"

echo.
echo ===================================================
echo   DONE! Open %WORKSPACE%\sparse\0 in COLMAP.
echo ===================================================
pause
