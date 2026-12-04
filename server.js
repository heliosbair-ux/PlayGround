const http = require('node:http')
const fs = require('node:fs')
const path = require('node:path')

const root = path.join(__dirname, 'dist')
const port = Number(process.env.PORT || 3000)
const contentTypes = {
  '.html': 'text/html; charset=utf-8',
  '.js': 'text/javascript; charset=utf-8',
  '.css': 'text/css; charset=utf-8',
  '.json': 'application/json; charset=utf-8',
  '.png': 'image/png',
  '.jpg': 'image/jpeg',
  '.svg': 'image/svg+xml'
}

http.createServer((request, response) => {
  const pathname = new URL(request.url, 'http://localhost').pathname
  let relative = decodeURIComponent(pathname === '/' ? '/index.html' : pathname)
  relative = path.normalize(relative).replace(/^([/\\])+/, '')
  const file = path.resolve(root, relative)
  if (!file.startsWith(`${root}${path.sep}`) && file !== path.join(root, 'index.html')) {
    response.writeHead(403).end('Forbidden')
    return
  }
  fs.readFile(file, (error, content) => {
    if (error) {
      response.writeHead(error.code === 'ENOENT' ? 404 : 500).end('Not found')
      return
    }
    response.writeHead(200, { 'Content-Type': contentTypes[path.extname(file)] || 'application/octet-stream' })
    response.end(content)
  })
}).listen(port, '0.0.0.0', () => console.log(`Serving ${root} on port ${port}`))
