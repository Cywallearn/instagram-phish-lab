#!/bin/bash
# Instagram Phishing Lab - Termux Runner
# FOR AUTHORIZED SECURITY TESTING ONLY

GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'

# Colors for output
clear

echo -e "${RED}"
echo "╔═══════════════════════════════════════════════╗"
echo "║     INSTAGRAM PHISHING LAB v1.0               ║"
echo "║     FOR AUTHORIZED SECURITY TESTING ONLY      ║"
echo "╚═══════════════════════════════════════════════╝"
echo -e "${NC}"

# Check dependencies
echo -e "${YELLOW}[*] Checking dependencies...${NC}"

if ! command -v python &> /dev/null; then
    echo -e "${RED}[!] Python not found. Installing...${NC}"
    pkg install python -y
fi

if ! command -v php &> /dev/null; then
    echo -e "${RED}[!] PHP not found. Installing...${NC}"
    pkg install php -y
fi

# Install Python packages
pip install flask requests 2>/dev/null

# Check if ngrok exists, offer to download
if ! command -v ngrok &> /dev/null; then
    echo -e "${YELLOW}[!] ngrok not found (optional - for public URL)${NC}"
    echo -e "${YELLOW}[*] You can use localhost or install ngrok manually${NC}"
    echo ""
fi

# Get local IP
IP_ADDR=$(ifconfig 2>/dev/null | grep -Eo 'inet (addr:)?([0-9]*\.){3}[0-9]*' | grep -Eo '([0-9]*\.){3}[0-9]*' | grep -v '127.0.0.1' | head -1)
if [ -z "$IP_ADDR" ]; then
    IP_ADDR="127.0.0.1"
fi

echo -e "${CYAN}[+] Local IP: ${IP_ADDR}${NC}"
echo ""

# Create directories
mkdir -p captured_data templates

# Start the server
echo -e "${GREEN}[+] Starting phishing server on port 5000...${NC}"
echo -e "${GREEN}[+] Dashboard: http://${IP_ADDR}:5000/dashboard${NC}"
echo -e "${GREEN}[+] Quiz Page: http://${IP_ADDR}:5000/${NC}"
echo -e "${GREEN}[+] Login Page: http://${IP_ADDR}:5000/login${NC}"
echo ""
echo -e "${YELLOW}[!] Share the quiz link with your target (authorized only)${NC}"
echo -e "${YELLOW}[!] Ctrl+C to stop the server${NC}"
echo ""

python server.py