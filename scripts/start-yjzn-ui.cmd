@echo off
setlocal
cd /d "%~dp0..\yjzn_ui\gateway-ui"
echo YJZN UI: http://127.0.0.1:8080
echo Gateway WS: ws://127.0.0.1:18789
node -e "const http=require('http');const fs=require('fs');const path=require('path');const root=process.cwd();const map={'.html':'text/html; charset=utf-8','.js':'application/javascript; charset=utf-8','.css':'text/css; charset=utf-8','.json':'application/json; charset=utf-8','.svg':'image/svg+xml','.png':'image/png','.jpg':'image/jpeg','.jpeg':'image/jpeg','.ico':'image/x-icon'};http.createServer((req,res)=>{try{const u=new URL(req.url,'http://127.0.0.1');let p=decodeURIComponent(u.pathname);if(p==='/'||p==='')p='/index.html';const fp=path.normalize(path.join(root,p));if(!fp.startsWith(root)){res.writeHead(403);res.end('Forbidden');return;}fs.readFile(fp,(e,b)=>{if(e){res.writeHead(404);res.end('Not Found');return;}res.setHeader('Content-Type',map[path.extname(fp).toLowerCase()]||'application/octet-stream');res.writeHead(200);res.end(b);});}catch{res.writeHead(500);res.end('Server Error');}}).listen(8080,'127.0.0.1',()=>console.log('Listening on http://127.0.0.1:8080'));"
