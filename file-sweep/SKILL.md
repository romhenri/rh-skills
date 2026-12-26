---
name: file-sweep
description: Open the File Sweep app (a local swipe-style web UI bundled in this skill) on a folder so the user triages its files one by one, deciding every trash/keep/rename/move themselves. Claude only launches the app with the folder preselected; it never decides a file's fate. Use this whenever the user says "file sweep", "/file-sweep", "sweep this folder", "sweep my Downloads/Desktop", "abre o file sweep", or wants to triage a cluttered folder by hand.
allowed-tools: Bash(node:*), Bash(lsof:*), Bash(open:*), Bash(xdg-open:*), Bash(curl:*)
---

# File Sweep

Launch the app, point it at the folder, open the browser. That is all.
Never trash, move, rename or judge files: every decision is the user's.

The app lives in `app/` next to this file (`server.js` + `public/index.html`,
zero dependencies, only Node). Call that folder `APP` below. Its
`config.json` (registered destinations, last folder) is created on first run
and stays local.

## Steps

1. **Folder** = the path given, else the current directory. Resolve it to an
   absolute path and check it is a directory. Needs `node`; if missing, say so
   and stop.

2. **Preselect the folder**: the UI fills its folder box from `lastDir` in
   `config.json`, so set it (keeps the registered destinations):

```bash
cd "$APP" && node -e '
const fs=require("fs"),p="config.json";
const c=fs.existsSync(p)?JSON.parse(fs.readFileSync(p)):{destinations:[]};
c.lastDir=process.argv[1]; fs.writeFileSync(p,JSON.stringify(c,null,2));' "<abs folder>"
```

3. **Start** the server with `run_in_background`, unless File Sweep already
   answers on 4321 (`curl -s localhost:4321 | grep -q "File Sweep"`). If
   something else holds 4321, use another port via `PORT=4322`.

```bash
cd "$APP" && node server.js
```

   Wait until `curl -s localhost:<port> >/dev/null` succeeds.

4. **Open** `http://localhost:<port>` with `open` (macOS) or `xdg-open`
   (Linux). Tell the user in one line that the folder is preselected, then
   press start. If the server was already running, they may need to refresh.

Leave the server running until the user says they are done, then stop it by
its task id (only if this session started it).
