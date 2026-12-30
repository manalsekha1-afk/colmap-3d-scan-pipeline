# 3D Leg & Object Scanner (One-Click COLMAP Autopilot)

Want to turn normal phone photos into a 3D model without clicking through confusing menus or crashing your laptop? These two double-clickable scripts run **COLMAP** (a free 3D reconstruction tool) automatically from start to finish.

---

## Step 1: Check Which File You Need (Takes 10 Seconds)
Different laptops have different graphics chips. Pick the right script so your computer doesn't crash:

1. Press `Ctrl + Shift + Esc` on your keyboard to open **Task Manager**.
2. Click the **Performance** tab on the left (the little graph icon).
3. Scroll down the left list and click **GPU 0** (and **GPU 1** if you have two):
   * **If it says `NVIDIA` (GeForce, RTX, GTX):** Download `run_gpu.bat` (builds a full, solid 3D model).
   * **If it only says `Intel` or `AMD` (no NVIDIA):** Download `run_cpu.bat` (runs safely on your laptop's main processor without crashing and builds the 3D point cloud).

---

## Step 2: Set Up Your Folders
1. Open **File Explorer** -> **This PC** -> **Local Disk (C:)**.
2. Create a new folder named `LegScan`.
3. Open `LegScan` and create a folder inside it named `images`.
4. Put your `.jpg` / `.jpeg` photos inside `C:\LegScan\images`.

> **Tip for scanning a leg or smooth object:** 3D software struggles with smooth skin because there are no sharp corners to track. Stick small strips of **patterned tape or stickers** around the leg first, and take **100–160 overlapping photos** walking in a circle around it.

---

## Step 3: Download COLMAP & This Script
1. **Get COLMAP:** Go to the [COLMAP Releases Page](https://github.com), download the Windows `.zip` file (`colmap-x64-windows-cuda.zip`), right-click it, choose **Extract All...**, type `C:\COLMAP` as the destination, and click **Extract**.
2. **Get my script:** At the top of this page, click on `run_cpu.bat` (or `run_gpu.bat`), then click the **Download raw file** icon (the little downward arrow pointing into a tray on the right side).

---

## Step 4: Run the Autopilot!
1. Find the `run_cpu.bat` (or `run_gpu.bat`) file you just downloaded and **double-click** it.
   * *If Windows shows a "Windows protected your PC" pop-up, click **More info** -> **Run anyway**.*
2. A black window will pop up and ask you 3 questions. If you put your folders in `C:\COLMAP` and `C:\LegScan\images`, **just press `Enter` three times!**
3. Leave your laptop plugged in and wait for the black window to finish (usually **15–45 minutes** depending on how many photos you have).

---

## Step 5: View Your 3D Model
1. Open `C:\COLMAP` and double-click `COLMAP.bat`.
2. In the top menu, click **File** -> **Import Model**.
3. Go to `C:\LegScan\Output_Auto\sparse\0` and click **Select Folder**.
4. Press `Ctrl + R` on your keyboard to center your 3D model!
   * *Note for `run_cpu.bat` users:* Because CPU mode builds a **sparse** model, it will look like a 3D cloud of dots rather than a solid statue. Go to **Render -> Render options**, increase **Point size** to `5.0`, and uncheck **Images** to hide the red camera icons so you can see the shape clearly.
