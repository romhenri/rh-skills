---
name: file-sweep
description: Open the File Sweep app (romhenri/file-sweep, a local swipe-style web UI) on a folder so the user triages its files one by one, deciding every trash/keep/rename/move themselves. Claude only launches the app with the folder preselected; it never decides a file's fate. Use this whenever the user says "file sweep", "/file-sweep", "sweep this folder", "sweep my Downloads/Desktop", "abre o file sweep", or wants to triage a cluttered folder by hand.
allowed-tools: Bash(git:*), Bash(node:*), Bash(lsof:*), Bash(open:*), Bash(curl:*)
---

# File Sweep

Launch the app, point it at the folder, open the browser. That is all.
Never trash, move, rename or judge files: every decision is the user's.

## Steps

1. **Folder** = the path given, else the current directory. Resolve it to an
   absolute path and check it is a directory.

2. **App**: use `~/DDev/file-sweep`. If it is missing:

```bash
git clone https://github.com/romhenri/file-sweep ~/DDev/file-sweep
```

3. **Preselect the folder**: the UI fills its folder box from `lastDir` in
   `config.json`, so set it (keeps the registered destinations):

```bash
cd ~/DDev/file-sweep && node -e '
const fs=require("fs"),p="config.json";
const c=fs.existsSync(p)?JSON.parse(fs.readFileSync(p)):{destinations:[]};
c.lastDir=process.argv[1]; fs.writeFileSync(p,JSON.stringify(c,null,2));' "<abs folder>"
```

4. **Start** the server unless port 4321 is already serving
   (`lsof -i :4321 -sTCP:LISTEN`). Start it with `run_in_background`:

```bash
cd ~/DDev/file-sweep && node server.js
```

   Wait until `curl -s localhost:4321 >/dev/null` succeeds.

5. **Open** it: `open http://localhost:4321`. Tell the user in one line that
   the folder is preselected, then press start. If the server was already
   running with another folder loaded, they may need to refresh the page.

Leave the server running until the user says they are done, then stop it by
its task id (only if this session started it).
