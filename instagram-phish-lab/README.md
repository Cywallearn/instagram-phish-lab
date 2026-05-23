# Instagram Phishing Lab - Educational Demo

> **FOR AUTHORIZED SECURITY TESTING AND EDUCATIONAL PURPOSES ONLY**
> This tool demonstrates how attackers clone login pages to harvest credentials.
> Only use on systems you own or have explicit written permission to test.

## 📋 Overview

This lab creates a realistic phishing scenario with:
1. A professional-looking quiz website offering "$500 Instagram coupons"
2. Social proof elements (fake winner notifications, countdown timers)
3. A perfectly cloned Instagram login page
4. Credential capture and logging system
5. Live dashboard for monitoring captured data

## 🚀 Quick Start (Termux)

```bash
pkg update -y && pkg install git python php -y
git clone https://github.com/YOUR_USERNAME/instagram-phish-lab
cd instagram-phish-lab
bash setup.sh
bash termux-runner.sh