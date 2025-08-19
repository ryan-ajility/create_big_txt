#!/bin/bash

# Build script for create_big_txt on macOS/Linux

echo "========================================"
echo "Building create_big_txt"
echo "========================================"
echo ""

# Color codes for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Check if Rust is installed
if command -v rustc &> /dev/null; then
    rust_version=$(rustc --version)
    echo -e "${GREEN}✓ Rust is installed: $rust_version${NC}"
    echo ""
else
    echo -e "${RED}✗ ERROR: Rust/Cargo is not installed!${NC}"
    echo ""
    echo -e "${YELLOW}Please install Rust first:${NC}"
    echo "  curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh"
    echo "  source \$HOME/.cargo/env"
    echo ""
    exit 1
fi

# Build the project
echo -e "${YELLOW}Building release version...${NC}"
echo ""

if cargo build --release; then
    echo ""
    echo -e "${GREEN}========================================"
    echo "BUILD SUCCESSFUL!"
    echo "========================================${NC}"
    echo ""
    echo -e "${CYAN}The executable is located at:${NC}"
    echo "  target/release/create_big_txt"
    echo ""
    echo -e "${CYAN}Quick test examples:${NC}"
    echo "  ./target/release/create_big_txt --size 1024 --output test.txt"
    echo "  ./target/release/create_big_txt --help"
    echo ""
    
    # Make sure it's executable
    chmod +x target/release/create_big_txt
    
    # Ask if user wants to install globally
    read -p "Would you like to install it to /usr/local/bin? (requires sudo) (y/n): " -n 1 -r
    echo ""
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        if sudo cp target/release/create_big_txt /usr/local/bin/; then
            echo -e "${GREEN}✓ Installed successfully to /usr/local/bin${NC}"
            echo "You can now use 'create_big_txt' from anywhere!"
        else
            echo -e "${RED}Failed to install to /usr/local/bin${NC}"
        fi
    fi
    
    echo ""
    # Ask if user wants to run a test
    read -p "Would you like to create a test file now? (y/n): " -n 1 -r
    echo ""
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        echo ""
        echo -e "${YELLOW}Creating a 1KB test file...${NC}"
        ./target/release/create_big_txt --size 1024 --output test_1kb.txt
        if [ -f "test_1kb.txt" ]; then
            file_size=$(stat -f%z "test_1kb.txt" 2>/dev/null || stat -c%s "test_1kb.txt" 2>/dev/null)
            echo ""
            echo -e "${GREEN}✓ Test file created successfully!${NC}"
            echo "  File: test_1kb.txt"
            echo "  Size: $file_size bytes"
        fi
    fi
else
    echo ""
    echo -e "${RED}========================================"
    echo "BUILD FAILED!"
    echo "========================================${NC}"
    echo ""
    echo -e "${YELLOW}Please check the error messages above.${NC}"
    exit 1
fi
