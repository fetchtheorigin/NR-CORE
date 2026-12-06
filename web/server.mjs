// Web front for the NR-27.7.X13 Flash client running in Ruffle.
//
// One origin serves everything the browser needs:
//   /               -> public/index.html (the Ruffle page)
//   /ruffle/*       -> the self-hosted Ruffle build from node_modules
//   /WebMain.swf    -> the client build (NR-27.7.X13/bin-web/WebMain.swf)
//   /ws             -> WebSocket <-> TCP bridge to the game server (wServer, port 2050)
//   /assets/*       -> proxied to the account server like the rest, gzipped on the way
//                      when that helps (client images and data, see NR-27.7.X13/tools/assets.mjs)
//   anything else   -> proxied to the account server (server.exe, port 8080)
//
// Serving the page and proxying the account server from the same origin means
// the browser never makes a cross-origin request, so server.exe needs no CORS changes.
//
// Environment variables (all optional):
//   WEB_HOST  address to listen on        (default 127.0.0.1; use 0.0.0.0 to allow other machines)
//   WEB_PORT  port to listen on           (default 8000)
//   ACCOUNT   account server host:port    (default 127.0.0.1:8080)
//   GAME      game server host:port       (default 127.0.0.1:2050)
//   SWF       path to the client SWF      (default ../NR-27.7.X13/bin-web/WebMain.swf)

import http from "node:http";
import net from "node:net";
import fs from "node:fs";
import path from "node:path";
import zlib from "node:zlib";
import { fileURLToPath } from "node:url";
import { WebSocketServer } from "ws";

const here = path.dirname(fileURLToPath(import.meta.url));
const WEB_HOST = process.env.WEB_HOST || "127.0.0.1";
const WEB_PORT = Number(process.env.WEB_PORT || 8000);
const [ACCOUNT_HOST, ACCOUNT_PORT] = splitHostPort(process.env.ACCOUNT || "127.0.0.1:8080");
const [GAME_HOST, GAME_PORT] = splitHostPort(process.env.GAME || "127.0.0.1:2050");
const SWF = path.resolve(here, process.env.SWF || "../NR-27.7.X13/bin-web/WebMain.swf");
const PUBLIC_DIR = path.join(here, "public");
const RUFFLE_DIR = path.join(here, "node_modules", "@ruffle-rs", "ruffle");

const MIME = {
  ".html": "text/html; charset=utf-8",
  ".js": "text/javascript; charset=utf-8",
  ".css": "text/css; charset=utf-8",
  ".json": "application/json",
  ".map": "application/json",
  ".wasm": "application/wasm",
  ".swf": "application/x-shockwave-flash",
  ".png": "image/png",
  ".ico": "image/x-icon",
};

function splitHostPort(s) {
  const i = s.lastIndexOf(":");
  return [s.slice(0, i), Number(s.slice(i + 1))];
}

// Already-compressed formats (PNG, JPG, SWF) gain nothing from gzip.
const COMPRESSIBLE = new Set([".js", ".wasm", ".json", ".dat", ".html", ".css", ".xml", ".map"]);

function wantsGzip(req, file) {
  return COMPRESSIBLE.has(path.extname(file).toLowerCase()) &&
    /\bgzip\b/.test(req.headers["accept-encoding"] || "");
}

function log(...args) {
  console.log(new Date().toISOString().slice(11, 19), ...args);
}

// Serves a file from inside `root`, refusing anything that resolves outside it.
function serveFile(req, res, root, relPath, cache) {
  const full = path.resolve(root, "." + path.posix.normalize("/" + relPath));
  if (!full.startsWith(root + path.sep) && full !== root) {
    res.writeHead(403).end();
    return;
  }
  fs.stat(full, (err, st) => {
    if (err || !st.isFile()) {
      res.writeHead(404, { "Content-Type": "text/plain" }).end("Not found");
      return;
    }
    const headers = {
      "Content-Type": MIME[path.extname(full).toLowerCase()] || "application/octet-stream",
      "Cache-Control": cache,
      "Vary": "Accept-Encoding",
    };
    const stream = fs.createReadStream(full);
    if (wantsGzip(req, full)) {
      res.writeHead(200, { ...headers, "Content-Encoding": "gzip" });
      stream.pipe(zlib.createGzip({ level: 6 })).pipe(res);
    } else {
      res.writeHead(200, { ...headers, "Content-Length": st.size });
      stream.pipe(res);
    }
  });
}

function proxyToAccountServer(req, res) {
  const headers = { ...req.headers, host: `${ACCOUNT_HOST}:${ACCOUNT_PORT}` };
  const upstream = http.request(
    { host: ACCOUNT_HOST, port: ACCOUNT_PORT, method: req.method, path: req.url, headers },
    (up) => {
      // server.exe compresses most replies with raw deflate and labels them
      // "Content-Encoding: deflate". The Flash client inflates replies itself
      // (AppEngineRetryLoader), as it does under AIR, so drop the header and pass
      // the compressed bytes through instead of letting the browser decode them.
      const headers = { ...up.headers };
      delete headers["content-encoding"];
      const pathname = req.url.split("?")[0];
      if (pathname.startsWith("/assets/") && up.statusCode === 200 && wantsGzip(req, pathname)) {
        delete headers["content-length"];
        res.writeHead(200, { ...headers, "content-encoding": "gzip", vary: "Accept-Encoding" });
        up.pipe(zlib.createGzip({ level: 6 })).pipe(res);
        return;
      }
      res.writeHead(up.statusCode || 502, headers);
      up.pipe(res);
    },
  );
  upstream.on("error", (e) => {
    log("account server unreachable:", e.message);
    if (!res.headersSent) res.writeHead(502, { "Content-Type": "text/plain" });
    res.end("Account server unreachable. Is server.exe running?");
  });
  req.pipe(upstream);
}

const server = http.createServer((req, res) => {
  const url = new URL(req.url, "http://x");
  const p = decodeURIComponent(url.pathname);

  if (req.method === "GET" || req.method === "HEAD") {
    if (p === "/" || p === "/index.html") return serveFile(req, res, PUBLIC_DIR, "index.html", "no-cache");
    if (p === "/WebMain.swf") return serveFile(req, res, path.dirname(SWF), path.basename(SWF), "no-cache");
    if (p.startsWith("/ruffle/")) return serveFile(req, res, RUFFLE_DIR, p.slice("/ruffle/".length), "max-age=86400");
    if (p.startsWith("/static/")) return serveFile(req, res, PUBLIC_DIR, p.slice(1), "no-cache");
  }
  proxyToAccountServer(req, res);
});

// Ruffle turns each flash.net.Socket into a WebSocket to the proxyUrl configured
// in index.html. Bytes are passed through untouched in both directions.
const wss = new WebSocketServer({ noServer: true, perMessageDeflate: false });
let nextId = 1;

server.on("upgrade", (req, socket, head) => {
  if (new URL(req.url, "http://x").pathname !== "/ws") {
    socket.destroy();
    return;
  }
  wss.handleUpgrade(req, socket, head, (ws) => bridge(ws, req));
});

function bridge(ws, req) {
  const id = nextId++;
  const who = req.socket.remoteAddress;
  const tcp = net.connect({ host: GAME_HOST, port: GAME_PORT });
  tcp.setNoDelay(true);
  const pending = [];
  let open = false;

  log(`[ws ${id}] ${who} -> ${GAME_HOST}:${GAME_PORT}`);

  tcp.on("connect", () => {
    open = true;
    for (const chunk of pending) tcp.write(chunk);
    pending.length = 0;
  });
  tcp.on("data", (chunk) => {
    if (ws.readyState === ws.OPEN) ws.send(chunk, { binary: true });
  });
  tcp.on("close", () => {
    log(`[ws ${id}] game server closed the connection`);
    ws.close();
  });
  tcp.on("error", (e) => {
    log(`[ws ${id}] game server error: ${e.message}`);
    ws.close(1011, "game server unreachable");
  });

  ws.on("message", (data) => {
    const chunk = Buffer.isBuffer(data) ? data : Buffer.concat(data);
    if (open) tcp.write(chunk);
    else pending.push(chunk);
  });
  ws.on("close", () => {
    log(`[ws ${id}] browser closed the connection`);
    tcp.destroy();
  });
  ws.on("error", () => tcp.destroy());
}

if (!fs.existsSync(SWF)) {
  console.warn(`Warning: client SWF not found at ${SWF}. Build it with NR-27.7.X13\\BuildWeb.bat.`);
}

server.listen(WEB_PORT, WEB_HOST, () => {
  log(`NR web client: http://${WEB_HOST === "0.0.0.0" ? "localhost" : WEB_HOST}:${WEB_PORT}/`);
  log(`account server -> ${ACCOUNT_HOST}:${ACCOUNT_PORT}, game server -> ${GAME_HOST}:${GAME_PORT}`);
});
