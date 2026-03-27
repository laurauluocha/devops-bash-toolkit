#!/bin/bash

echo "=============================="
echo "   DevOps Bash Toolkit 🚀"
echo "=============================="

echo ""
echo "1. Running User Info Script..."
./scripts/user_info.sh

echo ""
echo "2. Running System Check..."
./scripts/system_check.sh

echo ""
echo "3. Creating Backup..."
./scripts/backup.sh .

echo ""
echo "All tasks completed successfully ✅"
echo "Check logs/ and backups/ folders"
