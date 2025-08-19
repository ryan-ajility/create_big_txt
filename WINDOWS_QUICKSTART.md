# Quick Start Guide for Windows Users (First Time Rust Users)

This guide will help you get `create_big_txt` running on your Windows machine in under 10 minutes!

## Step-by-Step Instructions

### 1. Install Rust (One-time setup - 5 minutes)

1. **Download the installer:**
   - Open your web browser
   - Go to: https://www.rust-lang.org/tools/install
   - Click the big button that says **"DOWNLOAD RUSTUP-INIT.EXE (64-BIT)"**
   - Save it to your Downloads folder

2. **Run the installer:**
   - Go to your Downloads folder
   - Double-click `rustup-init.exe`
   - A black terminal window will appear with text
   - Type `1` and press Enter (this selects the default installation)
   - Wait for it to download and install (2-3 minutes)
   - When you see "Press the Enter key to continue", press Enter
   - The window will close

3. **Verify it worked:**
   - Press `Windows Key + R` on your keyboard
   - Type `cmd` and press Enter
   - In the black window that appears, type: `rustc --version`
   - Press Enter
   - You should see something like: `rustc 1.75.0 (or newer)`
   - If you see an error, close the window and try opening a new one

### 2. Get the Project Files

**Easiest Method - Download ZIP:**

1. Ask your colleague for the project files or download them from GitHub
2. You should receive a ZIP file called `create_big_txt.zip`
3. Right-click the ZIP file and select "Extract All..."
4. Extract to: `C:\Users\[YourUsername]\Documents\`
5. You should now have a folder: `C:\Users\[YourUsername]\Documents\create_big_txt`

### 3. Build the Program (2 minutes)

**Method A - Double-click the build script:**

1. Open File Explorer
2. Navigate to: `C:\Users\[YourUsername]\Documents\create_big_txt`
3. Double-click `build_windows.bat`
4. A window will appear and start building the program
5. When it says "BUILD SUCCESSFUL!", you're ready!
6. Press any key to close the window

**Method B - Use PowerShell (if the .bat file doesn't work):**

1. Open File Explorer
2. Navigate to: `C:\Users\[YourUsername]\Documents\create_big_txt`
3. Hold Shift and right-click in the empty space
4. Select "Open PowerShell window here"
5. Type: `.\build_windows.ps1`
6. Press Enter
7. Follow the on-screen prompts

### 4. Use the Program

**From the project folder:**

1. Open Command Prompt or PowerShell in the project folder
2. Run this command to create a 1GB file:
   ```
   .\target\release\create_big_txt.exe --size 1073741824 --output big_file.txt
   ```

**Examples for different file sizes:**

```cmd
REM Create a 1KB test file
.\target\release\create_big_txt.exe --size 1024 --output small.txt

REM Create a 10MB file
.\target\release\create_big_txt.exe --size 10485760 --output medium.txt

REM Create a 100MB file
.\target\release\create_big_txt.exe --size 104857600 --output large.txt

REM Create a 1GB file (what you asked for)
.\target\release\create_big_txt.exe --size 1073741824 --output huge.txt
```

## Common Issues and Solutions

### "rustc is not recognized as a command"
- **Solution:** Close all Command Prompt/PowerShell windows and open new ones. Rust needs fresh windows to work.

### "Access is denied" error
- **Solution:** Make sure you're creating files in a folder where you have permission (like Documents or Desktop)

### Build fails with network error
- **Solution:** Check your internet connection. Rust needs to download some files the first time.

### "The system cannot find the path specified"
- **Solution:** Make sure you extracted the ZIP file and you're in the right folder. The path should be exactly: `C:\Users\[YourUsername]\Documents\create_big_txt`

### Antivirus blocks the .exe file
- **Solution:** This is normal for newly created programs. Add an exception in your antivirus for `create_big_txt.exe` or temporarily disable it.

## Need More Help?

If something doesn't work:

1. Take a screenshot of the error
2. Note which step you're on
3. Ask your colleague who shared this with you

## Tips for Daily Use

Once everything is working, you only need to:

1. Open Command Prompt
2. Navigate to where you want the file created
3. Run: `C:\Users\[YourUsername]\Documents\create_big_txt\target\release\create_big_txt.exe --size [BYTES] --output [FILENAME]`

Or copy the .exe file to a more convenient location and add it to your PATH (ask for help if needed).

---

**Remember:** You only need to install Rust once. After that, you can use the program anytime!
