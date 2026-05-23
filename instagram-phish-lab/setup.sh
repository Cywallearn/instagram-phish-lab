#!/bin/bash
# Instagram Phishing Lab - Setup Script
# FOR AUTHORIZED SECURITY TESTING ONLY

GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "${GREEN}[+] Setting up Instagram Phishing Lab...${NC}"

# Install dependencies
pkg install python php openssh termux-services -y
pip install flask requests

# Create directories
mkdir -p captured_data templates

# Setup credentials capture file
cat > captured_data/credentials.txt << 'EOF'
# ============================================
# CAPTURED CREDENTIALS LOG
# FOR AUTHORIZED PENETRATION TESTING ONLY
# ============================================
EOF

chmod 644 captured_data/credentials.txt

echo -e "${GREEN}[✓] Lab setup complete!${NC}"
echo -e "${GREEN}[+] Run: bash termux-runner.sh${NC}"