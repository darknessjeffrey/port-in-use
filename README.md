# port-in-use

## The problem
You start a program and get "address already in use" because some other process is holding the port, and you don't know which one.

## What it does
Finds the process listening on a given port, shows you what it is, and asks before killing it. If the port is free, it tells you so.

## Requirements
- Linux
- `ss` (iproute2, pre-installed on most distros)
- `sudo` (to see processes owned by other users)

## Usage
```bash
chmod +x port-killer.sh
./port-killer.sh <port>
```

## Example
```bash
./port-killer.sh 3000
```

## Example output
```
== What is using port 3000? ==
LISTEN 0  511  0.0.0.0:3000  0.0.0.0:*  users:(("node",pid=4821,fd=18))

  PID USER  CMD
 4821 user  node server.js

Kill process 4821? [y/N]
```

## License
MIT
