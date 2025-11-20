#! /bin/bash

sudo apt update
sudo apt upgrade -y
sudo apt install -y curl git cmake build-essential python3-dev libusb-1.0-0 libboost-all-dev
curl -fsS https://dl.brave.com/install.sh | sh
curl -LsSf https://astral.sh/uv/install.sh | sh
source ~/.bashrc
git clone https://github.com/deep-spectrum/Ares-IQ.git ares-iq
cd ares-iq
git submodule update --init
bash -lc "uv venv"
bash -lc "uv sync"

echo "Setup finished"
