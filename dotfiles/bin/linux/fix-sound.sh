#!/usr/bin/env bash
set -xeuo pipefail

echo 0000:84:00.0 | sudo tee /sys/bus/pci/drivers/thunderbolt/unbind
sleep 3
echo 0000:84:00.0 | sudo tee /sys/bus/pci/drivers/thunderbolt/bind
