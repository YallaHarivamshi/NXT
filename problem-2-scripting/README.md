# Linux System and Application Health Monitoring

## Project Overview

This project contains two Bash scripts developed on AWS EC2 using Amazon Linux 2023.

## Objective 1: System Health Monitoring

The system_health.sh script monitors:
- CPU utilization
- Memory utilization
- Disk utilization
- Running process count
- Threshold-based alerts

Results are stored in system_health.log.

## Objective 2: Application Health Checker

The app_health_check.sh script:
- Accepts an application URL as an argument.
- Checks the HTTP response using curl.
- Reports application status as UP or DOWN.
- Records the URL, timestamp and HTTP status code.

Results are stored in app_health.log.

## Prerequisites

- Linux
- Bash
- curl
- awk
- Standard Linux utilities

## Execution

Make scripts executable:

```bash
chmod +x system_health.sh app_health_check.sh
```

Run system monitoring:

```bash
./system_health.sh
```

Check an application:

```bash
./app_health_check.sh https://example.com
```

## Test Results

- Wisecow application: UP (HTTP 200)
- Invalid local endpoint: DOWN (HTTP 000)

## Environment

- AWS EC2
- Amazon Linux 2023
- Bash scripting
-
