# Linux-zero-to-hero

Linux fundamentals

Commands you'll use daily

Navigate: pwd, ls -la, cd
Files: cp, mv, rm, mkdir, touch, cat, less, head, tail -f
Search: grep, find, awk, sort | uniq -c, wc -l
Pipes (|) chain commands. Redirects (>, >>, 2>) send output to files.
Help: man <cmd>, <cmd> --help

Filesystem
Everything is a file, starting from /.

/etc holds config, /var/log holds logs, /home holds user data.
/tmp holds temporary files, /proc holds live kernel and process info, /dev holds devices.
Each file has an inode (metadata and block pointers). A hard link is another name for the same inode. A symlink is a pointer to a path.
df -h shows disk space per filesystem. du -sh shows what a directory uses.

Permissions
ls -l shows -rwxr-xr--: the file type, then owner, group, and others.

Read = 4, write = 2, execute = 1, so chmod 750 file = rwxr-x---.
chown user:group file changes ownership.
Directories need x to be entered.
Special bits: setgid on a directory (2770) makes new files inherit the group.
umask sets the default permissions for new files.
Troubleshooting method

Start with uptime, free -h and df -h to see which resource is the problem. Then find the process or directory responsible.

Problem	Symptoms	Find it	Fix
CPU	Slow system, load average above core count (nproc)	top, ps aux --sort=-%cpu | head, vmstat 1	Find the PID, then kill PID (use kill -9 last). Check whether the process is stuck in a loop or just busy. Look at %wa in top: high I/O wait means the disk is the real bottleneck.
Memory	Slowness, swapping, processes killed	free -h (read the available column), ps aux --sort=-%mem, dmesg | grep -i oom	Restart the leaking process, add swap or RAM, or set limits. The OOM killer is Linux killing something to survive.
Disk	"No space left on device"	df -h for which mount, du -sh /var/* | sort -h to drill down, find / -size +500M	Rotate or delete logs and clear caches. Also check df -i: running out of inodes (millions of tiny files) gives the same error.