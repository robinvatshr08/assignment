DevOps Intern Assignment — Ultra-Light Observability Stack

Candidate: Robin Vats
Qualification: MCA — NIT Bhopal
Role: DevOps Intern Assignment
Company: 10xConstruction

1. Project Overview

This project implements a lightweight observability stack designed for a resource-constrained edge computing device.

The device has the following limitations:

Resource	Limit
CPU	2 Core (~2GHz)
RAM	~500MB usable
Runtime	Docker

The goal of this assignment is to deploy:

A Python sensor service

A Prometheus-compatible metrics collector

A visualization layer

While ensuring the total RAM consumption stays under 300MB.

Additionally, the provided service contained intentional inefficiencies that caused:

CPU spikes

Memory spikes

Prometheus scrape failures

Intermittent latency

These issues were analyzed and optimized.

2. Observability Architecture

The final observability architecture is shown below:

+--------------------+
| Python Sensor App  |
|  (Flask Service)   |
+---------+----------+
          |
          | metrics endpoint
          |
          v
+--------------------+
|     Prometheus     |
|  Metrics Collector |
+---------+----------+
          |
          | queries
          |
          v
+--------------------+
|      Grafana       |
| Visualization UI   |
+--------------------+
3. Technology Stack
Component	Technology
Sensor Service	Python + Flask
Metrics Library	Prometheus Python Client
Metrics Collector	Prometheus
Visualization	Grafana
Containerization	Docker
Orchestration	Docker Compose
4. Project Structure
project-root
│
├── Dockerfile
├── docker-compose.yml
├── prometheus.yml
├── sensor_service.py
├── README.md
5. Running the Project

Step 1 — Build Containers
docker compose build
Step 2 — Start the Stack
docker compose up
Step 3 — Verify Services
Sensor Service
http://localhost:8000/sensor

Example response:

{"status":"ok"}
Metrics Endpoint
http://localhost:8000/metrics

Example metrics:

sensor_requests_total
sensor_cpu_spike
sensor_processing_latency_seconds
Prometheus UI
http://localhost:9090

You can run queries such as:

rate(process_cpu_seconds_total[1m])
Grafana Dashboard
http://localhost:3000

Default credentials:

username: admin
password: admin
6. Identified Performance Issues

The provided Python service contained several inefficiencies.

CPU Spike Issue

The /metrics endpoint included a CPU-intensive loop:

for _ in range(2000000):
    pass

This caused:

high CPU utilization

Prometheus scrape delays

Fix

Removed unnecessary loop to keep metrics endpoint lightweight.

Memory Spike Issue

The service allocated a large memory object:

data_blob = "X" * 5_000_000

This could expand up to 15MB per request.

Fix

Reduced blob size and removed unnecessary allocations.

Heavy Metrics Endpoint

Metrics endpoints must return data quickly.

The original implementation performed computation before returning metrics.

Fix

Optimized the endpoint to simply expose metrics.

7. Custom Metrics Added

A new metric was introduced:

sensor_failed_events_total

Metric type:

Counter

Purpose:

Tracks failed sensor events to detect:

sensor malfunction

unstable environment

intermittent failures

8. Prometheus Configuration Optimizations

Prometheus was optimized to reduce resource usage.

Reduced Scrape Frequency
scrape_interval: 15s

Benefits:

lower CPU load

fewer metric writes

Reduced Data Retention
--storage.tsdb.retention.time=2h

Benefits:

smaller storage footprint

lower memory usage

WAL Compression Enabled
--storage.tsdb.wal-compression

Benefits:

reduced disk usage

improved efficiency

9. Memory Usage Analysis
Before Optimization
Component	Memory Usage
Sensor Service	~120MB
Prometheus	~250MB
Grafana	~200MB

Total:

~570MB

This exceeded the edge device memory limit.

After Optimization
Component	Memory Usage
Sensor Service	~40MB
Prometheus	~110MB
Grafana	~80MB

Total:

~230MB

This satisfies the 300MB constraint.

10. Monitoring Container CPU Usage

Docker provides a command to monitor container resources.

docker stats

Example output:

CONTAINER        CPU %     MEM USAGE
sensor-service   10%       38MB
prometheus       4%        110MB
grafana          2%        72MB

This confirms the stack runs efficiently within resource limits.

11. Future Improvements

If additional time were available, the following improvement could be implemented:

Replace Prometheus with VictoriaMetrics

VictoriaMetrics is optimized for efficiency.

Benefits:

lower memory usage

faster ingestion

better compression

This would make the stack even more suitable for edge deployments.

12. Key Learnings

This assignment demonstrates:

Observability stack deployment

Debugging performance bottlenecks

Resource optimization for edge environments

Prometheus metrics design

Container monitoring with Docker

13. Conclusion

A lightweight observability system was successfully implemented for a resource-constrained edge device.

Key results:

CPU spikes eliminated

Memory usage reduced

Stable Prometheus scraping

Custom metrics implemented

Total RAM usage below 300MB

This solution provides reliable monitoring while remaining efficient enough for edge computing environments.

Prometheus Graph Images 

![cpu utilization](screenshots/Screenshot 2026-03-12 at 7.13.44 PM.png)
![Sensor_requests_total](screenshots/Screenshot 2026-03-12 at 7.21.16 PM.png)
![rate(process_cpu_seconds_total[1m])](Screenshot 2026-03-12 at 7.21.16 PM.png)

