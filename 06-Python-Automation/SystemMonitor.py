import psutil

print("CPU Usage")
print(psutil.cpu_percent())

print("\nMemory Usage")
print(psutil.virtual_memory())