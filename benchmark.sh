#!/bin/bash
# ============================================================
#  CODEGRAMMER — Language Speed Benchmark
#  ALL THREE tested at identical conditions. Fair comparison.
# ============================================================

if ! command -v ab &> /dev/null; then
  echo "Installing apache2-utils..."
  sudo apt install -y apache2-utils
fi

REQUESTS=10000
CONCURRENCY=100

echo ""
echo "============================================================"
echo "  CODEGRAMMER — Language Benchmark"
echo "  ALL three: ${REQUESTS} requests, ${CONCURRENCY} concurrent"
echo "  Same test. Same conditions. Fair comparison."
echo "============================================================"

run_bench() {
  local name=$1
  local port=$2
  local url="http://localhost:$port/"

  echo ""
  echo "  Testing $name on port $port ..."

  if ! curl -s -o /dev/null -w "%{http_code}" "$url" 2>/dev/null | grep -q "200"; then
    echo "  ERROR: $name not responding on port $port"
    echo "  Run: bash start.sh"
    return 1
  fi

  local result
  result=$(ab -n "$REQUESTS" -c "$CONCURRENCY" "$url" 2>/dev/null)

  local rps mean median p99 failed
  rps=$(echo    "$result" | grep "Requests per second" | awk '{print $4}')
  mean=$(echo   "$result" | grep "Time per request"    | head -1 | awk '{print $4}')
  median=$(echo "$result" | grep "  50%"               | awk '{print $2}')
  p99=$(echo    "$result" | grep "  99%"               | awk '{print $2}')
  failed=$(echo "$result" | grep "Failed requests"     | awk '{print $3}')

  echo "  ┌──────────────────────────────────────────────┐"
  printf  "  │  %-44s│\n" "$name"
  echo    "  ├──────────────────────────────────────────────┤"
  printf  "  │  Requests/sec     : %-24s│\n" "$rps"
  printf  "  │  Mean latency     : %-19s ms  │\n" "$mean"
  printf  "  │  Median (p50)     : %-19s ms  │\n" "$median"
  printf  "  │  99th pct (p99)   : %-19s ms  │\n" "$p99"
  printf  "  │  Failed requests  : %-24s│\n" "$failed"
  echo    "  └──────────────────────────────────────────────┘"

  case "$name" in
    "Node.js") NODE_RPS=$rps; NODE_P50=$median; NODE_P99=$p99 ;;
    "Python")  PY_RPS=$rps;   PY_P50=$median;   PY_P99=$p99  ;;
    "C++")     CPP_RPS=$rps;  CPP_P50=$median;  CPP_P99=$p99  ;;
  esac
}

run_bench "Node.js" 3001
run_bench "Python"  3002
run_bench "C++"     3003

echo ""
echo "============================================================"
echo "  SUMMARY — Same test, all three languages"
echo "  ${REQUESTS} requests | ${CONCURRENCY} concurrent | lower latency = better"
echo "============================================================"
echo ""
printf "  %-10s | %14s | %10s | %10s\n" "Language" "Requests/sec" "p50 (ms)" "p99 (ms)"
echo   "  ──────────────────────────────────────────────────"
printf "  %-10s | %14s | %10s | %10s\n" "Node.js" "${NODE_RPS:-n/a}" "${NODE_P50:-n/a}" "${NODE_P99:-n/a}"
printf "  %-10s | %14s | %10s | %10s\n" "Python"  "${PY_RPS:-n/a}"   "${PY_P50:-n/a}"   "${PY_P99:-n/a}"
printf "  %-10s | %14s | %10s | %10s\n" "C++"     "${CPP_RPS:-n/a}"  "${CPP_P50:-n/a}"  "${CPP_P99:-n/a}"
echo ""
echo "============================================================"
echo "  What do these numbers mean?"
echo ""
echo "  Requests/sec  how many clients the server handles per second"
echo "  p50 latency   half of all requests finished by this time"
echo "  p99 latency   99% of requests finished by this time"
echo "                this is your real-world worst case number"
echo ""
echo "  Fastest != always best choice. See the ebook for why."
echo "============================================================"
echo ""
