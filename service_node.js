const http = require('http');
const PORT = 3001;

const server = http.createServer((req, res) => {
  if (req.method === 'GET' && req.url === '/') {
    const data = {
      message:   'Hello from Node.js',
      language:  'JavaScript',
      port:      PORT,
      timestamp: new Date().toISOString(),
      pid:       process.pid
    };
    res.writeHead(200, { 'Content-Type': 'application/json' });
    res.end(JSON.stringify(data, null, 2));

  } else if (req.url === '/health') {
    res.writeHead(200, { 'Content-Type': 'application/json' });
    res.end(JSON.stringify({ status: 'ok', uptime: process.uptime() }));

  } else {
    res.writeHead(404, { 'Content-Type': 'application/json' });
    res.end(JSON.stringify({ error: 'not found' }));
  }
});

server.listen(PORT, () => {
  console.log('[Node.js] Running on port', PORT, '| PID:', process.pid);
});
