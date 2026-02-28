#!/bin/bash
# ============================================================
#  CODEGRAMMER — Quick test: hit all three services
# ============================================================

echo ""
echo "============================================"
echo "  CODEGRAMMER — Testing All Services"
echo "============================================"

check_service() {
  local name=$1
  local url=$2
  echo ""
  echo "--- $name ---"
  response=$(curl -s -o /dev/null -w "%{http_code}" "$url" 2>/dev/null)
  if [ "$response" = "200" ]; then
    echo "Status: OK (HTTP 200)"
    curl -s "$url" | python3 -m json.tool 2>/dev/null || curl -s "$url"
  else
    echo "Status: FAILED (HTTP $response)"
    echo "Is the service running? Check: pm2 list"
  fi
}

check_service "Node.js  (port 3001)" "http://localhost:3001/"
check_service "Python   (port 3002)" "http://localhost:3002/"
check_service "C++      (port 3003)" "http://localhost:3003/"

echo ""
echo "============================================"
echo "  Health checks"
echo "============================================"
echo ""
echo "Node.js  /health -> $(curl -s http://localhost:3001/health)"
echo "Python   /health -> $(curl -s http://localhost:3002/health)"
echo "C++      /health -> $(curl -s http://localhost:3003/health)"
echo ""
