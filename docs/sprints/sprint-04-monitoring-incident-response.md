# Sprint 4 Report — Monitoring & Incident Response

| Field | Value |
|---|---|
| Sprint | `4` |
| Period | `Not recorded` |
| Status | `Completed` |
| Author | `Ekin Alkan — Junior Cloud Engineer` |
| Environment | `Ubuntu Server 24.04.5 LTS; VirtualBox 7.2.22; 2 GB RAM; 2 CPUs; NAT networking` |
| Last Updated | `2026-12-03` |

---

## 1. Overview

This sprint focused on Linux server monitoring, service health checks, log inspection, and incident response.

The objective was to monitor system resources, detect application and web server failures, and restore services. Monitoring activities covered CPU load, memory, disk usage, Nginx, and the FastAPI application.

Two incidents were simulated: an API service outage and an Nginx outage. Both incidents were detected, investigated, and manually recovered. A reusable monitoring script was also created and tested successfully.

## 2. Learning Objectives

- [x] Monitor CPU load, memory, and disk utilization on Ubuntu Server.
- [x] Inspect systemd service health and listening network ports.
- [x] Read and interpret service logs using journalctl.
- [x] Detect and investigate application and web server outages.
- [x] Restore failed services and verify application availability.
- [x] Create and execute a reusable Bash monitoring script.

## 3. Concepts and Explanations

### System Resource Monitoring

System monitoring helps administrators understand whether a server has sufficient resources to operate reliably.

CPU load provides information about system workload. Memory monitoring helps identify resource pressure, while disk monitoring helps prevent storage exhaustion.

Commands such as `uptime`, `free`, and `df` provide useful system health information.

### Service Health Monitoring

Linux services managed by systemd can be inspected using `systemctl`.

The `active` state indicates that a service is currently running. The `enabled` state indicates that it is configured to start automatically during boot.

Both Nginx and linuxops-api were verified as active and enabled.

### Log Monitoring

The `journalctl` command provides access to systemd journal entries.

Application and web server logs help identify startup failures, shutdown events, connection problems, and other operational issues.

### Incident Detection and Recovery

Incident response involves identifying a failure, investigating its impact, restoring the affected service, and verifying recovery.

During this sprint, API and Nginx outages were simulated by manually stopping their respective services.

The incidents were recovered through manual service restarts. These tests demonstrated detection and recovery procedures, not automatic incident remediation.

---

## 4. Commands Used

| Task | Command | Purpose |
|---|---|---|
| System baseline | `hostnamectl` | Inspect server identity and operating system |
| CPU load | `uptime` | Inspect system load averages |
| Memory | `free -h` | Inspect RAM and swap usage |
| Disk | `df -h` | Inspect filesystem utilization |
| Directory usage | `sudo du -sh /var /opt /home` | Inspect directory storage usage |
| Block devices | `lsblk` | Inspect available storage devices |
| Service health | `systemctl status nginx linuxops-api` | Inspect service states |
| Service state | `systemctl is-active nginx` | Verify whether a service is running |
| Network sockets | `ss -tulpn` | Inspect listening ports |
| Application logs | `sudo journalctl -u linuxops-api -n 30 --no-pager` | Inspect API logs |
| Web server logs | `sudo journalctl -u nginx -n 30 --no-pager` | Inspect Nginx logs |
| API test | `curl -i http://127.0.0.1/health` | Verify HTTP health endpoint |
| API incident | `sudo systemctl stop linuxops-api` | Simulate API outage |
| API recovery | `sudo systemctl start linuxops-api` | Restore API service |
| Nginx incident | `sudo systemctl stop nginx` | Simulate web server outage |
| Nginx recovery | `sudo systemctl start nginx` | Restore web server |
| Monitoring script | `chmod +x ~/monitor.sh && ~/monitor.sh` | Execute system health monitoring |

**Command Reference:** [Linux Command Reference](../reference/command-reference.md)

---

## 5. Expected vs. Actual Output

### 5.1 System Resource Baseline

**Expected:**

- Ubuntu server identity and operating system information.
- CPU load and memory usage information.
- Filesystem capacity and available storage.
- Network interface information.

**Actual:**

- Hostname: `linuxops-server`
- Operating System: `Ubuntu 24.04.5 LTS`
- Network address: `10.0.2.15/24`
- Root filesystem: `12 GB`
- Disk usage: `4.9 GB`
- Available disk space: `5.8 GB`
- Disk utilization: `47%`

**Notes:**

The server was operating normally during the baseline inspection.

**Test Status:** `Passed`

### 5.2 CPU and Memory Monitoring

**Expected:**

CPU load and memory usage should be available without errors.

**Actual:**

```text
System load: 0.00, 0.00, 0.00

Mem: 1.9Gi total
     390Mi used
     1.3Gi free
     1.5Gi available

Swap: 2.0Gi total
      0B used
```

**Notes:**

The system had sufficient available memory and no swap usage during this observation.

**Test Status:** `Passed`

### 5.3 Service Health

**Expected:**

Both Nginx and linuxops-api should be active and enabled.

**Actual:**

```text
nginx: active
linuxops-api: active
```

Nginx listened on port 80. Uvicorn listened on `127.0.0.1:8000`.

**Notes:**

The application remained bound to localhost, while Nginx handled external HTTP access.

**Test Status:** `Passed`

### 5.4 Log Inspection

**Expected:**

Service logs should be accessible through journalctl.

**Actual:**

Nginx and linuxops-api journal entries were inspected. Successful startup, shutdown, and reload events were observed.

**Notes:**

The inspected logs did not show an unresolved service failure.

**Test Status:** `Passed`

### 5.5 API Incident Detection

**Expected:**

Stopping linuxops-api should make the application unavailable through the Nginx reverse proxy.

**Actual:**

```text
linuxops-api: inactive

HTTP/1.1 502 Bad Gateway
```

**Notes:**

Nginx remained available but could not reach the stopped upstream FastAPI application.

**Test Status:** `Passed`

### 5.6 API Incident Recovery

**Expected:**

Starting linuxops-api should restore the application endpoint.

**Actual:**

```text
linuxops-api: active

HTTP/1.1 200 OK

{"status":"ok"}
```

**Notes:**

The API service was manually restarted and the health endpoint returned HTTP 200.

**Test Status:** `Passed`

### 5.7 Nginx Incident Detection

**Expected:**

Stopping Nginx should prevent HTTP requests from reaching the web server, while FastAPI remains active.

**Actual:**

```text
nginx: inactive
linuxops-api: active

curl: (7) Failed to connect
Connection refused
```

**Notes:**

The application remained active, but the HTTP entry point was unavailable.

**Test Status:** `Passed`

### 5.8 Nginx Incident Recovery

**Expected:**

Starting Nginx should restore HTTP access through the reverse proxy.

**Actual:**

```text
nginx: active
linuxops-api: active

HTTP/1.1 200 OK

{"status":"ok"}
```

**Notes:**

Nginx was manually restarted and the health endpoint became accessible again.

**Test Status:** `Passed`

### 5.9 Monitoring Script Execution

**Expected:**

The monitoring script should report CPU load, memory usage, disk utilization, and service health.

**Actual:**

```text
===== LINUXOPS SYSTEM HEALTH REPORT =====

--- CPU Load ---
load average: 0.00, 0.00, 0.00

--- Memory Usage ---
Mem: 1.9Gi total
     390Mi used
     1.3Gi free
     1.5Gi available

--- Disk Usage ---
12G  4.9G  5.8G  47% /

--- Service Health ---
nginx: ACTIVE
linuxops-api: ACTIVE

===== MONITORING COMPLETED =====
```

**Notes:**

The script completed successfully on Ubuntu Server and reported both services as active.

**Test Status:** `Passed`

---

## 6. Configuration Details

| File / Setting | Change | Reason |
|---|---|---|
| `scripts/monitor.sh` | Created a Bash system health monitoring script | Provide a reusable monitoring procedure |
| Nginx configuration | No persistent changes | Existing reverse proxy configuration was tested |
| systemd services | No persistent changes | Existing service definitions were inspected and tested |
| UFW | No persistent changes | Existing firewall configuration was retained |

The monitoring script checks CPU load, memory usage, root filesystem usage, and the active state of Nginx and linuxops-api.

## 7. Screenshots and Evidence

All evidence is stored under `evidence/sprint-04/`.

| Evidence | File | What It Demonstrates |
|---|---|---|
| System baseline | `01-system-baseline.png` | Hostname, OS, uptime, memory, disk, and network information |
| CPU and memory | `02-cpu-memory-monitoring.png` | CPU load and RAM usage |
| Disk monitoring | `03-disk-monitoring.png` | Filesystem and directory usage |
| Service health | `04-service-health.png` | Nginx and API service states and listening ports |
| System logs | `05-system-logs.png` | Journal entries for application and web server |
| API incident detection | `06-api-incident-detection.png` | API inactive state and HTTP 502 response |
| API incident recovery | `07-api-incident-recovery.png` | API restored and HTTP 200 response |
| Nginx incident detection | `08-nginx-incident-detection.png` | Nginx outage and connection refusal |
| Nginx incident recovery | `09-nginx-incident-recovery.png` | Nginx restored and HTTP 200 response |
| Monitoring script output | `10-monitoring-script-output.png` | Successful execution of the monitoring script |

## 8. Troubleshooting Notes

- **Problem:** The API became unavailable during the simulated outage.
  - **Fix:** Inspected the service state, confirmed the HTTP 502 response, and manually restarted linuxops-api.
  - **Result:** The health endpoint returned HTTP 200.

- **Problem:** HTTP connections were refused during the Nginx outage.
  - **Fix:** Confirmed that Nginx was inactive while FastAPI remained active, then manually restarted Nginx.
  - **Result:** HTTP access was restored.

- **Problem:** The monitoring script was initially executed in Windows PowerShell instead of Ubuntu.
  - **Fix:** Established an SSH connection to the Ubuntu server and executed the script in the correct environment.
  - **Result:** The script ran successfully.

**Troubleshooting Log:** `Not applicable — incidents are documented in this report and their evidence screenshots.`

## 9. Deliverables Checklist

- [x] System resource monitoring completed.
- [x] CPU, memory, and disk usage inspected.
- [x] Nginx and API service health verified.
- [x] Application and web server logs inspected.
- [x] API outage simulated, detected, and recovered.
- [x] Nginx outage simulated, detected, and recovered.
- [x] Reusable Bash monitoring script created and tested.
- [x] Incident and monitoring evidence collected.
- [x] Sprint 4 evidence committed and pushed to GitHub.

## 10. Final Reflection

This sprint provided practical experience with monitoring and incident response on a Linux server.

The most important exercise was understanding the difference between an application failure and a web server failure. The API outage produced an HTTP 502 response because Nginx was still running but its upstream FastAPI application was unavailable. The Nginx outage produced a connection refusal because the HTTP entry point itself was stopped.

Log inspection and service status checks helped identify the source of each incident. Manual recovery restored both services successfully.

Creating the monitoring script also provided a repeatable way to inspect the server's basic health without entering multiple commands individually.

In future work, monitoring could be extended with automated alerts, resource thresholds, and centralized log collection.

## 11. Outstanding Work and Next Steps

| Outstanding Item | Reason / Current Status | Planned Sprint |
|---|---|---|
| Automated monitoring alerts | Not implemented in this project | Future improvement |
| Centralized log aggregation | Not implemented | Future improvement |
| Automated incident remediation | Incidents were recovered manually | Future improvement |

These items are future improvements and are not part of the completed Sprint 4 deliverables.

## 12. Sprint Conclusion

**Overall Status:** `Completed`

**Summary:**

Sprint 4 successfully completed the planned monitoring and incident response activities. System resources, service health, and logs were inspected. API and Nginx outages were simulated, detected, and manually recovered. A reusable Bash monitoring script was created and successfully tested on Ubuntu Server.

All ten evidence screenshots were collected, and the monitoring script and evidence were committed and pushed to the Sprint 4 branch.
