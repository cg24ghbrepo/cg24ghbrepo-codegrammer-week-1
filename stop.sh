#!/bin/bash
echo ""
echo "Stopping all services..."
pm2 delete svc-node svc-python svc-cpp 2>/dev/null || true
pm2 list
echo ""
echo "All stopped."
echo ""
