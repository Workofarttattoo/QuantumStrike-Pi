#!/bin/bash
# QuantumStrike Pi - Automated Installation Script
# Copyright (c) 2025 Joshua Hendricks Cole (DBA: Corporation of Light). All Rights Reserved. PATENT PENDING.

set -e

echo "========================================="
echo "🔮 QuantumStrike Pi Installation"
echo "========================================="
echo ""
echo "⚠️  FOR AUTHORIZED SECURITY TESTING ONLY"
echo ""
echo "This will install:"
echo "  - Quantum computing stack (Qiskit)"
echo "  - AI reasoning engine (Ollama/Llama)"
echo "  - Penetration testing tools"
echo "  - Stealth & evasion modules"
echo ""
read -p "Continue? (yes/no): " confirm

if [ "$confirm" != "yes" ]; then
    echo "Installation cancelled."
    exit 1
fi

echo ""
echo "[1/7] Updating system..."
sudo apt update && sudo apt upgrade -y

echo ""
echo "[2/7] Installing quantum stack..."
sudo apt install -y python3-pip python3-dev cmake build-essential
pip3 install qiskit qiskit-aer qiskit-ibm-runtime pennylane numpy scipy

echo ""
echo "[3/7] Installing AI stack..."
# Install Ollama
curl -fsSL https://ollama.com/install.sh | sh

# Pull lightweight model
ollama pull llama3.1:8b-instruct-q4_K_M

pip3 install transformers torch --index-url https://download.pytorch.org/whl/cpu

echo ""
echo "[4/7] Installing penetration testing tools..."
sudo apt install -y \
    metasploit-framework \
    nmap \
    wireshark \
    aircrack-ng \
    sqlmap \
    nikto \
    hydra \
    john \
    hashcat \
    recon-ng \
    exploitdb \
    python3-scapy

echo ""
echo "[5/7] Installing QuantumStrike modules..."
sudo mkdir -p /opt/quantumstrike
sudo cp -r quantum_engine /opt/quantumstrike/
sudo cp -r ai_reasoner /opt/quantumstrike/
sudo cp -r stealth_engine /opt/quantumstrike/
sudo cp -r tools /opt/quantumstrike/

# Make tools executable
sudo chmod +x /opt/quantumstrike/tools/*/bin/*

echo ""
echo "[6/7] Setting up system service..."
sudo cp quantumstrike.service /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable quantumstrike

echo ""
echo "[7/7] Configuring environment..."
echo 'export PATH="/opt/quantumstrike/tools/bin:$PATH"' >> ~/.bashrc
echo 'export QUANTUMSTRIKE_HOME="/opt/quantumstrike"' >> ~/.bashrc

echo ""
echo "========================================="
echo "✅ Installation Complete!"
echo "========================================="
echo ""
echo "Next steps:"
echo "1. Reboot: sudo reboot"
echo "2. Start service: sudo systemctl start quantumstrike"
echo "3. Run first scan: quantumnmap --help"
echo ""
echo "Documentation: /opt/quantumstrike/docs/"
echo "Support: echo@aios.is | 725-224-2617"
echo ""
echo "⚠️  REMEMBER: Only use on authorized targets!"
echo "========================================="
