# LinuxOps: Linux Server Deployment, Networking & Monitoring

An individual engineering project that simulates the day-to-day responsibilities of a Junior Cloud Engineer: building, securing, deploying, monitoring, and troubleshooting a Linux server from scratch.

> **Project status:** Sprints 1, 2, 3, and 4 have been completed. The project includes Linux server administration, secure SSH access, UFW firewall configuration, Nginx reverse proxy, a FastAPI application, systemd service management, system monitoring, and incident response exercises. All completed work is supported by technical documentation and evidence screenshots.

## Table of Contents

1. [Project Overview](#project-overview)
2. [Project Objectives](#project-objectives)
3. [Architecture](#architecture)
4. [Tech Stack](#tech-stack)
5. [Project Structure](#project-structure)
6. [Sprint Roadmap](#sprint-roadmap)
7. [Prerequisites](#prerequisites)
8. [Installation](#installation)
9. [Configuration](#configuration)
10. [Deployment](#deployment)
11. [Verification and Testing](#verification-and-testing)
12. [Monitoring](#monitoring)
13. [Troubleshooting](#troubleshooting)
14. [Security Considerations](#security-considerations)
15. [Known Limitations](#known-limitations)
16. [Future Improvements](#future-improvements)

---

## Project Overview

| Item | Detail |
|---|---|
| Project name | LinuxOps |
| Track | Cloud Engineering |
| Duration | 4 weeks (4 sprints) |
| Operating system | Ubuntu Server 24.04.5 LTS |
| Virtualization | Oracle VirtualBox |
| Application | Python + FastAPI |
| Web server / reverse proxy | Nginx |
| Service management | systemd |
| Firewall | UFW |
| Automation | Bash |
| Version control | Git and GitHub |

LinuxOps covers the lifecycle of a small Linux-hosted service. The project includes Linux server installation, user and permission management, networking fundamentals, secure SSH access, firewall configuration, web server setup, application deployment, and system service management.

The project is developed incrementally. Each sprint includes practical implementation, verification, evidence, and technical documentation.

Sprints 1, 2, and 3 established the Linux environment, secured network access, and deployed a FastAPI application behind an Nginx reverse proxy. Sprint 4 added resource monitoring, service health checks, log inspection, incident detection, and manual recovery exercises.

## Project Objectives

- Understand Linux fundamentals and filesystem management.
- Manage users, groups, and file permissions.
- Understand process and service management.
- Develop Bash scripts for system information and automation.
- Learn IP addressing, DNS, TCP/UDP, and port management.
- Configure SSH remote access and key-based authentication.
- Understand NAT and Bridged networking in VirtualBox.
- Configure and test the UFW firewall.
- Install and configure Nginx as a reverse proxy.
- Deploy a FastAPI application using a Python virtual environment.
- Manage application services using systemd.
- Monitor server resources and analyze logs.
- Practice incident response and troubleshooting.
- Produce professional technical documentation.

## Architecture

### Current Environment

The environment consists of a Windows 11 host running an Ubuntu Server virtual machine through VirtualBox using NAT networking.

```text
Windows 11 Host
      |
      | VirtualBox NAT
      |
      |-- Host port 2222 -> Guest port 22 (SSH)
      |
      |-- Host port 8080 -> Guest port 80 (HTTP)
      |
      v
Ubuntu Server 24.04.5 LTS
      |
      |-- OpenSSH Server
      |-- SSH key-based authentication
      |-- UFW Firewall
      |-- Nginx Reverse Proxy
      |-- FastAPI Application
      |-- systemd Service
      |-- deploy service user
      |-- Bash system information and monitoring scripts
      |
      v
FastAPI: 127.0.0.1:8000
```

### Application Request Flow

```text
Windows Host / Client
        |
        | HTTP
        v
VirtualBox NAT
Host port 8080 -> Guest port 80
        |
        v
Nginx
Port 80
        |
        | Reverse Proxy
        v
FastAPI Application
127.0.0.1:8000
        |
        | Managed by systemd
        v
Ubuntu Server
```

Nginx receives HTTP requests on port 80 and forwards them to the FastAPI application listening on `127.0.0.1:8000`.

The application is managed by systemd and runs under the dedicated non-root `deploy` account.

## Tech Stack

| Layer | Technology | Status |
|---|---|---|
| Operating system | Ubuntu Server 24.04.5 LTS | Implemented |
| Virtualization | Oracle VirtualBox | Implemented |
| Remote access | OpenSSH | Implemented |
| SSH authentication | Ed25519 public-key authentication | Tested |
| Networking | VirtualBox NAT, IP, TCP, DNS | Practiced |
| Firewall | UFW | Configured and tested |
| Web server / reverse proxy | Nginx | Configured and tested |
| Application | Python, FastAPI | Deployed |
| Python environment | venv | Implemented |
| Service management | systemd | Configured and tested |
| Shell | Bash | Implemented |
| Automation | Bash scripting | Implemented |
| System monitoring | top, ps, df, free | Practiced |
| Networking tools | ip, ss, curl | Practiced |
| Version control | Git, GitHub | Implemented |
| Documentation | Markdown | Implemented |

## Project Structure

The repository separates application code, configuration examples, documentation, scripts, and evidence.

```text
LinuxOps/
├── README.md
├── .gitattributes
├── .gitignore
├── app/
│   ├── main.py
│   └── requirements.txt
├── docs/
│   ├── architecture/
│   │   └── vm-environment.md
│   ├── guides/
│   │   └── installation-guide.md
│   ├── reference/
│   │   └── command-reference.md
│   ├── sprints/
│   │   ├── sprint-01-linux-fundamentals.md
│   │   ├── sprint-01-troubleshooting-log.md
│   │   ├── sprint-02-networking-security.md
│   │   ├── sprint-03-application-deployment.md
│   │   └── sprint-04-monitoring-incident-response.md
│   └── templates/
│       ├── command-reference.md
│       ├── incident-report.md
│       ├── installation-guide.md
│       ├── sprint-report.md
│       ├── test-report.md
│       └── troubleshooting-log.md
├── evidence/
│   ├── sprint-01/
│   ├── sprint-02/
│   ├── sprint-03/
│   └── sprint-04/
├── nginx/
│   └── linuxops-api
├── scripts/
│   ├── monitor.sh
│   └── sysinfo.sh
└── systemd/
    └── linuxops-api.service
```

## Sprint Roadmap

| Sprint | Focus | Key Deliverables | Status |
|---|---|---|---|
| 1 | Linux Fundamentals | Ubuntu setup, user and permission management, Bash system information script, documentation and evidence | Completed |
| 2 | Networking and Security | SSH key authentication, UFW firewall, Nginx installation, HTTP and port tests, documentation and evidence | Completed |
| 3 | Deployment and Service Management | FastAPI application, Python virtual environment, systemd service, Nginx reverse proxy, endpoint tests and reboot verification | Completed |
| 4 | Monitoring and Incident Response | Monitoring script, two incident scenarios (API and Nginx outage), log inspection, evidence and lessons learned | Completed |

### Sprint 1 — Linux Fundamentals

The first sprint established the Ubuntu Server environment and covered Linux administration fundamentals.

Completed activities included:

- Ubuntu Server installation and initial configuration.
- User and group management.
- Filesystem permissions and ownership.
- Basic process and resource inspection.
- Network interface and routing inspection.
- Bash system information script.
- SSH connectivity verification.

Documentation:
- [Sprint 1 Report](docs/sprints/sprint-01-linux-fundamentals.md)
- [Sprint 1 Troubleshooting Log](docs/sprints/sprint-01-troubleshooting-log.md)

### Sprint 2 — Networking and Security

The second sprint focused on networking fundamentals and server security.

Completed activities included:

- Studied IP addressing, DNS, TCP/UDP, localhost, NAT, and Bridged networking.
- Configured SSH public-key authentication using Ed25519.
- Verified SSH access without password authentication.
- Configured UFW default incoming and outgoing policies.
- Allowed SSH (22/tcp) and HTTP (80/tcp).
- Installed and enabled Nginx.
- Verified Nginx service status and listening ports.
- Tested HTTP access locally and from the Windows host.
- Performed a controlled blocked-port test on TCP port 8081.
- Verified UFW block events in kernel logs.

Documentation:
- [Sprint 2 Report](docs/sprints/sprint-02-networking-security.md)

Architecture documentation:
- [Virtual Machine Environment](docs/architecture/vm-environment.md)

### Sprint 3 — Deployment and Service Management

The third sprint focused on deploying and managing a Python web application.

Completed activities included:

- Created a Python virtual environment.
- Developed a FastAPI application.
- Implemented `GET /health` and `GET /info` endpoints.
- Configured the application to run under the dedicated non-root `deploy` account.
- Created and enabled a systemd service.
- Verified automatic service restart behavior.
- Configured Nginx as a reverse proxy to `127.0.0.1:8000`.
- Verified HTTP responses through Nginx from the Windows host.
- Rebooted the virtual machine and verified that the application service started automatically.
- Inspected application logs using `journalctl`.

Documentation:
- [Sprint 3 Report](docs/sprints/sprint-03-application-deployment.md)

Configuration files:
- [systemd Service](systemd/linuxops-api.service)
- [Nginx Configuration](nginx/linuxops-api)

Evidence:
- [Sprint 3 Evidence Directory](evidence/sprint-03/)

### Sprint 4 — Monitoring and Incident Response

Sprint 4 focused on monitoring Linux server resources, checking service health, inspecting logs, and practicing incident response.

Completed activities:

- Created and tested `scripts/monitor.sh`.
- Monitored CPU load, memory, and disk usage.
- Checked Nginx and linuxops-api service health.
- Inspected application and web server logs using `journalctl`.
- Simulated an API service outage and verified the HTTP 502 response.
- Manually recovered the API service and verified HTTP 200.
- Simulated an Nginx outage and verified connection refusal.
- Manually recovered Nginx and verified HTTP 200.
- Documented incident procedures and collected ten evidence screenshots.

Incident scenarios not performed:

- Port conflict.
- Misconfigured reverse proxy or firewall.

Documentation:
- [Sprint 4 Report](docs/sprints/sprint-04-monitoring-incident-response.md)

Evidence:
- [Sprint 4 Evidence Directory](evidence/sprint-04/)

Monitoring script:
- [System Health Monitoring Script](scripts/monitor.sh)

## Prerequisites

Expected requirements:

- A host computer capable of running VirtualBox.
- Oracle VirtualBox.
- Ubuntu Server 24.04.5 LTS.
- A GitHub account.
- Git installed on the host computer.
- Basic terminal access.

### Virtual Machine Configuration

| Resource | Configuration |
|---|---|
| Operating system | Ubuntu Server 24.04.5 LTS |
| RAM | 2048 MB |
| CPUs | 2 |
| Virtual disk | 25 GB |
| Network | NAT |

## Installation

The Ubuntu Server installation process is documented in:

- [Installation Guide](docs/guides/installation-guide.md)
- [Sprint 1 Report](docs/sprints/sprint-01-linux-fundamentals.md)

The installation guide covers virtual machine creation, Ubuntu Server installation, initial configuration, and SSH setup.

## Configuration

The project environment includes:

- Ubuntu Server initial setup.
- Dedicated `deploy` user.
- User and group verification.
- Directory ownership and permission management.
- OpenSSH service activation.
- VirtualBox NAT networking.
- SSH access through port forwarding.
- SSH Ed25519 public-key authentication.
- UFW firewall activation and rule configuration.
- Nginx installation and service activation.
- FastAPI application deployment.
- systemd service configuration.
- Nginx reverse proxy configuration.

### Firewall Configuration

The UFW firewall is active with the following default policies:

| Policy | Configuration |
|---|---|
| Default incoming | Deny |
| Default outgoing | Allow |
| SSH | Allow TCP 22 |
| HTTP | Allow TCP 80 |

Both IPv4 and IPv6 rules were verified.

A controlled test on TCP port 8081 confirmed that incoming traffic to a non-allowed port was blocked by UFW.

### Nginx Configuration

Nginx is configured as a reverse proxy.

- Listens on port 80.
- Forwards incoming requests to `127.0.0.1:8000`.
- Passes relevant HTTP headers to the FastAPI application.

### Application Configuration

The FastAPI application exposes:

| Endpoint | Purpose |
|---|---|
| `GET /health` | Returns application health status |
| `GET /info` | Returns application name, version, and Python version |

The application listens on `127.0.0.1:8000` and is managed by systemd.

### Repository Security Rules

- Only example configuration files should be committed.
- Real credentials, passwords, private keys, and tokens must never be stored in Git.
- Machine-specific configuration should remain separate from public documentation.
- Only necessary network ports should be exposed.

## Deployment

The FastAPI application is deployed on Ubuntu Server using a Python virtual environment.

Deployment components:

- Python virtual environment under `/opt/linuxops-api/.venv`.
- Application directory under `/opt/linuxops-api`.
- Dedicated non-root `deploy` service account.
- systemd service named `linuxops-api`.
- Uvicorn application server bound to `127.0.0.1:8000`.
- Nginx reverse proxy listening on port 80.

The systemd service is configured to restart the application when it exits unsuccessfully and to start automatically during system boot.

## Verification and Testing

### Sprint 1 Verification

- Ubuntu Server environment inspection.
- Hostname and operating system verification.
- User and group verification.
- File permission and ownership checks.
- Process and resource inspection.
- Network interface and routing inspection.
- SSH remote connection verification.
- Bash system information script execution.

### Sprint 2 Verification

- SSH public-key authentication without password authentication.
- SSH connectivity after enabling UFW.
- UFW rule and default policy inspection.
- Nginx service status verification.
- Nginx listening port inspection using `ss`.
- Local HTTP response verification using `curl`.
- Windows-to-VM HTTP connectivity verification.
- Controlled blocked-port test on TCP 8081.
- UFW kernel log inspection using `journalctl`.

### Sprint 3 Verification

- FastAPI `/health` endpoint returned HTTP 200.
- FastAPI `/info` endpoint returned HTTP 200.
- systemd service status verified as active and enabled.
- Application restart behavior tested.
- Nginx configuration syntax verified using `nginx -t`.
- HTTP requests successfully forwarded by Nginx to FastAPI.
- Windows host successfully accessed the API through port 8080.
- Virtual machine rebooted and automatic application service startup verified.
- Application logs inspected using `journalctl`.

### Sprint 4 Verification

- CPU load, memory, and disk usage inspected.
- Nginx and linuxops-api service health verified.
- Application and web server logs inspected.
- API outage detected through an HTTP 502 response and manually recovered.
- Nginx outage detected through connection refusal and manually recovered.
- Both services verified as active after recovery.
- Monitoring script executed successfully.
- Ten evidence screenshots collected.

Useful commands used throughout the project include:

```bash
hostnamectl
whoami
id
groups
pwd
ls -la
ps aux
top
df -h
free -h
ip a
ip route
ss -tln
ss -tulpn
systemctl status ssh
systemctl status nginx
systemctl status linuxops-api
ufw status verbose
curl -i http://127.0.0.1/health
curl -i http://127.0.0.1/info
journalctl -u linuxops-api -n 30 --no-pager
```

## Monitoring

Sprint 1 introduced basic Linux system monitoring through standard command-line tools and a Bash script.

The `scripts/sysinfo.sh` script displays:

- Hostname.
- Operating system information.
- System uptime.
- Disk usage.
- Memory usage.
- Logged-in users.
- Top CPU-consuming processes.

The script was executed successfully in the Ubuntu Server environment.

Sprint 4 extended monitoring with the `scripts/monitor.sh` script, which reports CPU load, memory and disk usage, and the health of the Nginx and linuxops-api services.

Both scripts are stored in the repository as executable files. To run them from the repository root:

```bash
./scripts/sysinfo.sh
./scripts/monitor.sh
```

Tools used:

- `journalctl`
- `systemctl`
- `ss`
- `curl`
- Bash automation

## Troubleshooting

Troubleshooting activities are documented throughout the project.

Available documentation:

- [Sprint 1 Troubleshooting Log](docs/sprints/sprint-01-troubleshooting-log.md)
- [Sprint 2 Networking and Security Report](docs/sprints/sprint-02-networking-security.md)
- [Sprint 3 Application Deployment Report](docs/sprints/sprint-03-application-deployment.md)
- [Sprint 4 Monitoring and Incident Response Report](docs/sprints/sprint-04-monitoring-incident-response.md)

Sprint 3 included troubleshooting the missing Python virtual environment package, verifying systemd restart behavior, and checking application startup after a virtual machine reboot.

Sprint 4 documented two controlled incidents: an API service outage (detected through HTTP 502) and an Nginx outage (detected through connection refusal), both manually recovered. Port conflict and reverse proxy or firewall misconfiguration scenarios were not performed.

## Security Considerations

The project follows these security principles:

- Least privilege for users and services.
- Dedicated non-root application service account.
- Appropriate file and directory permissions.
- SSH key-based authentication.
- Default-deny incoming firewall policy.
- Allow only required network ports.
- Application bound to localhost behind Nginx.
- No passwords, private keys, tokens, or secrets in the repository.
- Separation of example configuration and sensitive local configuration.
- Verification of firewall behavior through controlled tests.

## Known Limitations

- The environment is based on a local VirtualBox virtual machine.
- The project does not demonstrate production readiness.
- No external load or performance testing has been conducted.
- Public cloud deployment is outside the current required scope.
- The application currently uses HTTP; TLS configuration is outside the completed sprint scope.
- Automated monitoring alerts and automated incident remediation have not been implemented.

Additional limitations discovered during the project will be documented here.

## Future Improvements

Possible extensions beyond the required project scope:

- Containerization with Docker.
- Orchestration with Kubernetes.
- Infrastructure as Code with Terraform.
- Deployment to AWS or Azure.
- Centralized metrics and dashboards.
- TLS certificates for the reverse proxy.
- Automated configuration management.

## Documentation and Contribution Conventions

Repository documentation is written in English. Personal learning notes may be written in Turkish.

Commit messages follow the Conventional Commits style.

Examples:

```text
docs(sprint-1): add installation guide
docs(sprint-2): document networking and security
feat(scripts): add system information script
feat(app): add health endpoint
feat(deployment): configure systemd and nginx
```

All project changes should reflect work that has actually been implemented and verified. Screenshots, command outputs, and test results should be linked to the relevant sprint documentation.

The project is maintained incrementally, with meaningful commits and GitHub updates throughout each sprint.