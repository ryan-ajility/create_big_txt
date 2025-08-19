# create_big_txt

A command-line tool to create text files of a specified size in bytes. Perfect for testing, benchmarking, or creating dummy data files.

## Table of Contents
- [Features](#features)
- [Installation](#installation)
  - [Windows (Detailed for Beginners)](#windows-detailed-for-beginners)
  - [macOS](#macos)
  - [Linux](#linux)
- [Usage](#usage)
- [Examples](#examples)
- [Building from Source](#building-from-source)
- [Troubleshooting](#troubleshooting)

## Features

- 📏 Create text files of exact byte sizes
- 📁 Custom output file paths
- 📝 Customizable text patterns
- 📊 Progress indicator for large files
- ⚡ Efficient memory usage for files of any size

## Installation

### Windows (Detailed for Beginners)

#### Step 1: Install Rust

1. **Download Rust Installer**
   - Go to https://www.rust-lang.org/tools/install
   - Click on "Download Rustup-Init.exe (64-bit)" 
   - Save the file to your Downloads folder

2. **Run the Installer**
   - Double-click the downloaded `rustup-init.exe`
   - You'll see a terminal window open with installation options
   - Type `1` and press Enter to proceed with the default installation
   - The installer will download and install Rust (this may take a few minutes)
   - When complete, press Enter to close the window

3. **Verify Installation**
   - Open a new Command Prompt or PowerShell window
     - Press `Windows Key + R`
     - Type `cmd` or `powershell` and press Enter
   - Type the following command and press Enter:
     ```cmd
     rustc --version
     ```
   - You should see something like: `rustc 1.xx.x (xxxxxxxxx 20xx-xx-xx)`
   - If you see "command not found", close the terminal and open a new one

#### Step 2: Download the Project

**Option A: Using Git (if you have it installed)**
```cmd
git clone https://github.com/yourusername/create_big_txt.git
cd create_big_txt
```

**Option B: Download as ZIP**
1. Download the project as a ZIP file from GitHub
2. Extract it to a folder like `C:\Users\YourName\Documents\create_big_txt`
3. Open Command Prompt/PowerShell and navigate to the folder:
   ```cmd
   cd C:\Users\YourName\Documents\create_big_txt
   ```

#### Step 3: Build the Project

1. **In the project directory**, run:
   ```cmd
   cargo build --release
   ```
   - This will download dependencies and compile the program
   - First time compilation may take 2-5 minutes
   - The executable will be created at `target\release\create_big_txt.exe`

#### Step 4: Run the Program

**From the project directory:**
```cmd
.\target\release\create_big_txt.exe --size 1024 --output test.txt
```

**Or add to PATH for global use:**
1. Copy `target\release\create_big_txt.exe` to a folder like `C:\Tools\`
2. Add `C:\Tools\` to your PATH:
   - Press `Windows Key + X` and select "System"
   - Click "Advanced system settings"
   - Click "Environment Variables"
   - Under "User variables", select "Path" and click "Edit"
   - Click "New" and add `C:\Tools\`
   - Click "OK" on all windows
   - Open a new Command Prompt and you can now use `create_big_txt` from anywhere

### macOS

#### Prerequisites
```bash
# Install Rust if you haven't already
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
source $HOME/.cargo/env
```

#### Build and Install
```bash
# Clone the repository
git clone https://github.com/yourusername/create_big_txt.git
cd create_big_txt

# Build the release version
cargo build --release

# Optional: Copy to a location in your PATH
sudo cp target/release/create_big_txt /usr/local/bin/
```

### Linux

#### Prerequisites
```bash
# Install Rust if you haven't already
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
source $HOME/.cargo/env
```

#### Build and Install
```bash
# Clone the repository
git clone https://github.com/yourusername/create_big_txt.git
cd create_big_txt

# Build the release version
cargo build --release

# Optional: Copy to a location in your PATH
sudo cp target/release/create_big_txt /usr/local/bin/
```

## Usage

### Basic Syntax
```bash
create_big_txt --size <BYTES> [OPTIONS]
```

### Options
| Option | Short | Description | Default |
|--------|-------|-------------|---------|
| `--size` | `-s` | Size of the file in bytes (required) | - |
| `--output` | `-o` | Output file path | `output.txt` |
| `--pattern` | `-p` | Text pattern to repeat | Lorem ipsum text |
| `--help` | `-h` | Show help message | - |
| `--version` | `-V` | Show version | - |

## Examples

### Windows Examples

```cmd
REM Create a 1KB file
create_big_txt.exe --size 1024 --output small.txt

REM Create a 1MB file
create_big_txt.exe --size 1048576 --output medium.txt

REM Create a 1GB file (1,073,741,824 bytes)
create_big_txt.exe --size 1073741824 --output large.txt

REM Create a file with custom pattern
create_big_txt.exe --size 10000 --pattern "TEST DATA " --output test.txt

REM Using short options
create_big_txt.exe -s 5000 -o myfile.txt -p "ABC123 "
```

### macOS/Linux Examples

```bash
# Create a 1KB file
./create_big_txt --size 1024 --output small.txt

# Create a 1MB file
./create_big_txt --size 1048576 --output medium.txt

# Create a 1GB file (1,073,741,824 bytes)
./create_big_txt --size 1073741824 --output large.txt

# Create a file with custom pattern
./create_big_txt --size 10000 --pattern "TEST DATA " --output test.txt

# Using short options
./create_big_txt -s 5000 -o myfile.txt -p "ABC123 "
```

### Common File Sizes Reference

| Size | Bytes | Command |
|------|-------|---------|
| 1 KB | 1,024 | `--size 1024` |
| 1 MB | 1,048,576 | `--size 1048576` |
| 10 MB | 10,485,760 | `--size 10485760` |
| 100 MB | 104,857,600 | `--size 104857600` |
| 1 GB | 1,073,741,824 | `--size 1073741824` |
| 5 GB | 5,368,709,120 | `--size 5368709120` |

## Building from Source

### Requirements
- Rust 1.70 or later
- Cargo (comes with Rust)

### Build Commands
```bash
# Debug build (faster compilation, slower execution)
cargo build

# Release build (slower compilation, faster execution)
cargo build --release

# Run directly without building first
cargo run -- --size 1024 --output test.txt

# Run tests (if any)
cargo test
```

## Troubleshooting

### Windows Issues

**"cargo: command not found"**
- Rust might not be in your PATH. Try:
  1. Close all terminal windows
  2. Open a new Command Prompt or PowerShell
  3. If still not working, reinstall Rust and make sure to restart your computer

**"Access Denied" when creating files**
- Make sure you have write permissions in the target directory
- Try running as Administrator (right-click Command Prompt → "Run as Administrator")
- Try creating the file in your Documents folder instead

**Antivirus blocking the executable**
- Some antivirus software may flag new executables
- Add an exception for `create_big_txt.exe` in your antivirus settings
- Or temporarily disable real-time protection while building/running

### macOS/Linux Issues

**"Permission denied"**
- Make sure the executable has execute permissions:
  ```bash
  chmod +x target/release/create_big_txt
  ```

**"No such file or directory"**
- Make sure you're in the correct directory
- Use `pwd` to check your current directory
- Use `ls` to list files in the current directory

### General Issues

**Out of disk space**
- Check available disk space before creating large files:
  - Windows: `dir` (look at "bytes free")
  - macOS/Linux: `df -h .`

**Program seems frozen**
- Large files take time to create
- Watch the progress indicator
- 1GB file typically takes 10-30 seconds depending on disk speed

## Performance Notes

- The program writes in 8KB chunks for optimal performance
- SSD drives will be significantly faster than HDD
- Creating very large files (>10GB) may take several minutes
- The release build is 5-10x faster than the debug build

## Contributing

Feel free to open issues or submit pull requests on GitHub!

## License

[Your chosen license]
