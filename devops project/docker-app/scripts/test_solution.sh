#!/bin/bash

# Get frontend IP
FRONTEND_IP=$(cd ../terraform && terraform output -raw frontend_ip)

# Test frontend availability
echo "Opening form at: http://$FRONTEND_IP"
curl -I http://$FRONTEND_IP

# Send test attendance submission
echo "Sending test data to /add-attendance..."
curl -X POST http://$FRONTEND_IP/add-attendance \
  -d "name=Demo User" \
  -d "email=demo@example.com" \
  -d "roll=1234" \
  -d "college=Demo College"

