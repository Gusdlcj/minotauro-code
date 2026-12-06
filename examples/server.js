// Servidor estático mínimo: node server.js [puerto] [host] [carpeta]
const http = require("http"), fs = require("fs"), path = require("path");
const port = +process.argv[2] || 8080, host = process.argv[3] || "127.0.0.1";
const root = path.resolve(process.argv[4] || ".");
const types = { ".html": "text/html", ".css": "text/css", ".js": "text/javascript", ".json": "application/json", ".png": "image/png", ".jpg": "image/jpeg" };
http.createServer((req, res) => {
  let p = path.join(root, decodeURIComponent(req.url.split("?")[0]));
  if (!p.startsWith(root)) { res.writeHead(403); return res.end("403"); }
  if (fs.existsSync(p) && fs.statSync(p).isDirectory()) p = path.join(p, "index.html");
  fs.readFile(p, (e, d) => {
    if (e) { res.writeHead(404); return res.end("404"); }
    res.writeHead(200, { "Content-Type": types[path.extname(p)] || "text/plain" }); res.end(d);
  });
}).listen(port, host, () => console.log(`http://${host}:${port}  (Ctrl+C para salir)`));
