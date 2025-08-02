#!/usr/bin/env python3
"""
Example monitoring script that runs every minute.
Replace with your actual monitoring logic.
"""

import os
from datetime import datetime

def main():
    timestamp = datetime.now().strftime("%Y-%m-%d %H:%M:%S")
    print(f"[{timestamp}] Health check running...")
    
    # Example: Check if a service is running
    # You can replace this with actual health checks
    
    print(f"[{timestamp}] System status: OK")

if __name__ == "__main__":
    main()