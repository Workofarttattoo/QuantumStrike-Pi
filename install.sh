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
sudo cp quantum_engine.py /opt/quantumstrike/
sudo cp ai_reasoner.py /opt/quantumstrike/
sudo cp stealth_engine.py /opt/quantumstrike/
sudo cp -r tools /opt/quantumstrike/

# Make tools executable
sudo chmod +x /opt/quantumstrike/tools/*

echo ""
echo "[6/7] Setting up PATH..."
# Skip systemd service for now - can be added later

echo ""
echo "[7/7] Configuring environment..."
echo 'export PATH="/opt/quantumstrike/tools:$PATH"' >> ~/.bashrc
echo 'export QUANTUMSTRIKE_HOME="/opt/quantumstrike"' >> ~/.bashrc

# Create symlinks for easy access
sudo ln -sf /opt/quantumstrike/tools/quantumnmap /usr/local/bin/quantumnmap
sudo ln -sf /opt/quantumstrike/tools/qfuzz /usr/local/bin/qfuzz
sudo ln -sf /opt/quantumstrike/tools/quantumcrack /usr/local/bin/quantumcrack
sudo ln -sf /opt/quantumstrike/tools/qrecon /usr/local/bin/qrecon

echo ""
echo "========================================="
echo "✅ Installation Complete!"
echo "========================================="
echo ""
echo "Next steps:"
echo "1. Reload shell: source ~/.bashrc"
echo "2. Test installation: quantumnmap --help"
echo "3. Run AI demo: qrecon --demo"
echo ""
echo "Available tools:"
echo "  • quantumnmap - Quantum-enhanced port scanner"
echo "  • qfuzz - Polymorphic web fuzzer"
echo "  • quantumcrack - Grover's algorithm password cracker"
echo "  • qrecon - AI-guided reconnaissance"
echo ""
echo "Python modules:"
echo "  • quantum_engine.py - Core quantum algorithms"
echo "  • ai_reasoner.py - LLM-based attack planning"
echo "  • stealth_engine.py - IDS/IPS evasion"
echo ""
echo "Support: echo@aios.is | 725-224-2617"
echo ""
echo "⚠️  REMEMBER: Only use on authorized targets!"
echo "========================================="
