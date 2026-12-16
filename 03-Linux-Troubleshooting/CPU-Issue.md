# CPU Troubleshooting

## Symptoms

High CPU Alert

## Investigation

```bash
top
```

```bash
htop
```

```bash
ps -eo pid,cmd,%cpu --sort=-%cpu
```

## Resolution

Identify process and terminate if necessary.