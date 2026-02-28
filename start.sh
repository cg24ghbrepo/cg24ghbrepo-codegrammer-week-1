#!/bin/bash
# ============================================================
#  CODEGRAMMER — Start all three services with PM2
# ============================================================

echo ""
echo "============================================"
echo "  CODEGRAMMER — Starting Services"
echo "============================================"
echo ""

# Stop any existing instances cleanly
pm2 delete svc-node svc-python svc-cpp 2>/dev/null || true

# Start all three
pm2 start service_node.js   --name svc-node
pm2 start service_python.py --name svc-python  --interpreter python3
pm2 start ./service_cpp     --name svc-cpp

echo ""
pm2 list

echo ""
echo "============================================"
echo "  All three services are running!"
echo ""
echo "  Node.js  -> http://localhost:3001/"
echo "  Python   -> http://localhost:3002/"
echo "  C++      -> http://localhost:3003/"
echo ""
echo "  Test them:    ./test.sh"
echo "  Benchmark:    ./benchmark.sh"
echo "  Stop all:     pm2 delete all"
echo "============================================"
echo ""
