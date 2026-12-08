const { createServer } = require('node:http');

const server = createServer((_request, response) => {
    response.writeHead(200, { 'Content-Type': 'text/plain; charset=utf-8' });
    response.end('Hello from Node.js!\n');
});

server.listen(3000, '0.0.0.0');
