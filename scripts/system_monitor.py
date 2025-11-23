import psutil, csv, datetime, os

log_path = os.path.join(os.path.dirname(__file__), '../logs/system_log.csv')

# Ensure logs directory exists
os.makedirs(os.path.dirname(log_path), exist_ok=True)

with open(log_path, 'a', newline='') as file:
    writer = csv.writer(file)
    writer.writerow([
        datetime.datetime.now(),
        psutil.cpu_percent(interval=1),
        psutil.virtual_memory().percent,
        psutil.disk_usage('/').percent
    ])

print("System metrics logged at", datetime.datetime.now())
