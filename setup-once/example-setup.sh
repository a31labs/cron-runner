#!/bin/bash
# Example one-time setup script
# This runs only when the container starts

echo "$(date): Running one-time setup..."

# Example: Install additional dependencies
# apt-get update && apt-get install -y some-package

# Example: Create necessary directories
# mkdir -p /app/data

# Example: Initialize configuration files
# cp /app/config.template /app/config.yml

echo "$(date): One-time setup completed"