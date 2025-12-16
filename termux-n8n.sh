#!/bin/bash

# termux-n8n.sh - n8n Installation Script for Termux (Android/ARM64)
# Author: DevCoreX

# Define ANSI Colors
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[0;33m'
CYAN='\033[0;36m'
NC='\033[0m'

echo -e "${CYAN}Starting n8n installation on Termux...${NC}"
echo -e "--------------------------------------------------------"

# 1. Install Base Packages (Node.js LTS, Python, and Build Tools)
echo -e "${YELLOW}1/4: Installing essential packages (Node.js LTS, Python, SQLite, and Clang)...${NC}"
yes | pkg update
yes | pkg upgrade
yes | pkg install nodejs-lts python sqlite build-essential binutils make clang

if [ $? -ne 0 ]; then
	echo -e "${RED}Error: Failed to install Termux packages. Check connection or repositories.${NC}"
	exit 1
fi

# 2. Python Configuration for node-gyp
echo -e "${YELLOW}2/4: Installing 'setuptools' for Python dependency resolution (needed by node-gyp)...${NC}"
pip install setuptools

if [ $? -ne 0 ]; then
	echo -e "${YELLOW}Warning: setuptools installation failed. Continuing, but this might cause warnings.${NC}"
fi

# 3. Workaround for the NDK (Native Development Kit) Error on Android
# This prevents native packages (like sqlite3) from failing because the Android NDK path is missing.
echo -e "${YELLOW}3/4: Configuring environment variable to bypass the 'android_ndk_path' error...${NC}"
export GYP_DEFINES="android_ndk_path=''"
echo -e "   -> GYP_DEFINES variable set to: ${CYAN}$GYP_DEFINES${NC}"

# 4. Global n8n Installation
echo -e "${YELLOW}4/4: Installing n8n globally with npm (this may take several minutes)...${NC}"
npm install -g n8n

if [ $? -eq 0 ]; then
	echo -e "${GREEN}n8n Installation completed successfully!${NC}"
	echo -e "--------------------------------------------------------"
	echo -e "To start n8n, execute the command:"
	echo -e "${CYAN}n8n${NC}"
	echo -e "Then access it from your web browser: ${GREEN}http://127.0.0.1:5678${NC}"
else
	echo -e "${RED}n8n installation failed. Please review the errors above.${NC}"
fi
