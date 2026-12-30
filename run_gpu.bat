@echo off
title COLMAP 3D Leg Scanner (NVIDIA GPU Mode)
echo ===================================================
echo   COLMAP Automated 3D Reconstruction (GPU Mode)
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
mkdir "%WORKSPACE%\dense" 2>nul

echo.
echo [Step 1/5] Finding tracking points (GPU)...
call "%COLMAP_PATH%" feature_extractor ^
  --database_path "%WORKSPACE%\database.db" ^
  --image_path "%IMAGES%" ^
  --SiftExtraction.use_gpu 1

echo.
echo [Step 2/5] Matching overlapping photos (GPU)...
call "%COLMAP_PATH%" sequential_matcher ^
  --database_path "%WORKSPACE%\database.db" ^
  --SiftMatching.use_gpu 1

echo.
echo [Step 3/5] Building 3D sparse model...
call "%COLMAP_PATH%" mapper ^
  --database_path "%WORKSPACE%\database.db" ^
  --image_path "%IMAGES%" ^
  --output_path "%WORKSPACE%\sparse"

echo.
echo [Step 4/5] Preparing images for solid 3D surface...
call "%COLMAP_PATH%" image_undistorter ^
  --image_path "%IMAGES%" ^
  --input_path "%WORKSPACE%\sparse\0" ^
  --output_path "%WORKSPACE%\dense" ^
  --output_type COLMAP ^
  --max_image_size 2000

echo.
echo [Step 5/5] Building solid 3D point cloud (fused.ply)...
call "%COLMAP_PATH%" patch_match_stereo ^
  --workspace_path "%WORKSPACE%\dense" ^
  --workspace_format COLMAP ^
  --PatchMatchStereo.geom_consistency true

call "%COLMAP_PATH%" stereo_fusion ^
  --workspace_path "%WORKSPACE%\dense" ^
  --workspace_format COLMAP ^
  --input_type geometric ^
  --output_path "%WORKSPACE%\dense\fused.ply"

echo.
echo ===================================================
echo   DONE! Solid 3D scan saved at %WORKSPACE%\dense\fused.ply
echo ===================================================
pause
