# CODEGRAMMER — Week 1: Microservices & REST APIs

Three REST API services in **Node.js**, **Python**, and **C++** — all managed by PM2.  
Includes a benchmark script to compare response times across languages.

---

## What's in this repo

| File | What it does |
|---|---|
| `service_node.js` | REST API in Node.js — runs on port 3001 |
| `service_python.py` | REST API in Python — runs on port 3002 |
| `service.cpp` | REST API in C++ — runs on port 3003 |
| `setup.sh` | Installs all dependencies + compiles C++ |
| `start.sh` | Starts all three services under PM2 |
| `test.sh` | Hits all three with curl and shows JSON responses |
| `benchmark.sh` | Runs load test and shows timing comparison |
| `stop.sh` | Stops all services |

---

## Quickstart

```bash
# 1. Clone
git clone https://github.com/YOUR_USERNAME/codegrammer-week1.git
cd codegrammer-week1

# 2. Install everything + compile C++
chmod +x *.sh
./setup.sh

# 3. Start all three services
./start.sh

# 4. Test they're working
./test.sh

# 5. Run the benchmark and see timing results
./benchmark.sh

# 6. Stop everything when done
./stop.sh
```

---

## What each service returns

All three return the same JSON structure — just a different `language` field:

```json
{
  "message": "Hello from Node.js",
  "language": "JavaScript",
  "port": 3001,
  "timestamp": "2024-01-15T10:30:00.000Z",
  "pid": 1234
}
```

---

## Benchmark output explained

```
  Requests/sec    : 12345     <- how many requests per second
  Mean latency    : 8 ms      <- average response time
  Median latency  : 6 ms      <- 50% of requests finish by this
  99th percentile : 45 ms     <- worst case for 99% of requests
  Failed requests : 0         <- should always be 0
```

---

## Requirements

- WSL Ubuntu or Debian
- Node.js 18+
- Python 3.8+
- g++ (via build-essential)
- PM2 (`npm install -g pm2`)
- apache2-utils (for `ab` — benchmark tool, auto-installed by benchmark.sh)

Run `./setup.sh` and it handles all of this for you.

---

## PM2 commands to know

```bash
pm2 list              # see all running services
pm2 logs              # tail all logs
pm2 logs svc-node     # tail one service
pm2 restart svc-node  # restart one
pm2 monit             # live CPU + memory dashboard
pm2 delete all        # stop and remove everything
```

---

*CODEGRAMMER — codegrammer.com*
