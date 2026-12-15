# Linux Zero to Hero

A beginner-friendly guide to Linux fundamentals and troubleshooting.

## Table of Contents

- [Linux Fundamentals](#linux-fundamentals)
  - [Commands](#commands-youll-use-daily)
  - [Filesystem](#filesystem)
  - [Permissions](#permissions)
- [Troubleshooting Method](#troubleshooting-method)

---

## Linux Fundamentals

### Commands You'll Use Daily

| Category | Commands |
|---|---|
| Navigate | `pwd`, `ls -la`, `cd` |
| Files | `cp`, `mv`, `rm`, `mkdir`, `touch`, `cat`, `less`, `head`, `tail -f` |
| Search | `grep`, `find`, `awk`, `sort \| uniq -c`, `wc -l` |
| Help | `man <cmd>`, `<cmd> --help` |

- Pipes (`|`) chain commands together.
- Redirects (`>`, `>>`, `2>`) send output to files.

### Filesystem

Everything is a file, starting from `/`.

| Path | Purpose |
|---|---|
| `/etc` | Configuration files |
| `/var/log` | Logs |
| `/home` | User data |
| `/tmp` | Temporary files |
| `/proc` | Live kernel and process info |
| `/dev` | Devices |

- Each file has an **inode** (metadata and block pointers).
- A **hard link** is another name for the same inode.
- A **symlink** is a pointer to a path.
- `df -h` shows disk space per filesystem.
- `du -sh` shows what a directory uses.

### Permissions

`ls -l` shows output like `-rwxr-xr--`: the file type, then owner, group, and others.

| Permission | Value |
|---|---|
| Read (`r`) | 4 |
| Write (`w`) | 2 |
| Execute (`x`) | 1 |

Example: `chmod 750 file` gives `rwxr-x---`.

- `chown user:group file` changes ownership.
- Directories need `x` to be entered.
- **setgid** on a directory (`chmod 2770 dir`) makes new files inherit the group.
- `umask` sets the default permissions for new files.

---

## Troubleshooting Method

Start with `uptime`, `free -h` and `df -h` to see which resource is the problem. Then find the process or directory responsible.

| Problem | Symptoms | Find it | Fix |
|---|---|---|---|
| **CPU** | Slow system, load average above core count (`nproc`) | `top`, `ps aux --sort=-%cpu \| head`, `vmstat 1` | Find the PID, then `kill PID` (use `kill -9` last). Check whether the process is stuck in a loop or just busy. Look at `%wa` in `top`: high I/O wait means the disk is the real bottleneck. |
| **Memory** | Slowness, swapping, processes killed | `free -h` (read the *available* column), `ps aux --sort=-%mem`, `dmesg \| grep -i oom` | Restart the leaking process, add swap or RAM, or set limits. The OOM killer is Linux killing something to survive. |
| **Disk** | "No space left on device" | `df -h` for which mount, `du -sh /var/* \| sort -h` to drill down, `find / -size +500M` | Rotate or delete logs and clear caches. Also check `df -i`: running out of **inodes** (millions of tiny files) gives the same error. |
