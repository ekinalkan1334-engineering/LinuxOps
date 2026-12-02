\# Sprint 3 Report â€” Application Deployment



| Field | Value |

|---|---|

| Sprint | `3` |

| Period | `Not recorded` |

| Status | `Completed` |

| Author | `Ekin Alkan â€” Junior Cloud Engineer` |

| Environment | `Ubuntu Server 24.04.5 LTS; VirtualBox 7.2.22; 2 GB RAM; 2 CPUs; 25 GB disk; NAT networking` |

| Last Updated | `2026-12-02` |



\---



\## 1. Overview



This sprint focused on deploying the LinuxOps FastAPI application on the Ubuntu Server VM. The application exposes `/health` and `/info`, runs from a Python virtual environment under the dedicated non-root `deploy` account, and is managed by systemd. Nginx acts as a reverse proxy and forwards HTTP requests to Uvicorn on `127.0.0.1:8000`.



The application endpoints were verified locally on the VM and from the Windows host through the VirtualBox NAT port forward. systemd restart behavior, service startup after a VM reboot, and application logs were also checked.



The technical implementation, verification activities, documentation, README update, and all eight evidence screenshots have been completed. Sprint 3 is complete.



\---



\## 2. Learning Objectives



\- \[x] Create and use a Python virtual environment for an application deployment.

\- \[x] Run an application as a dedicated non-root Linux user with a systemd service.

\- \[x] Configure Nginx as a reverse proxy and verify HTTP responses from the host.

\- \[x] Inspect service state and application logs with systemd and journalctl.

\- \[x] Verify that the enabled service starts when the Ubuntu VM boots.



\---



\## 3. Concepts and Explanations



\### Python virtual environment



A virtual environment keeps the Python packages required by this application separate from the operating system's Python packages. The project environment is located at `/opt/linuxops-api/.venv`. FastAPI and Uvicorn are installed into this environment, and systemd starts Uvicorn using the environment's executable.



\### Dedicated service user



The application runs as `deploy:deploy`, not as root. Its working directory is `/opt/linuxops-api`. This limits the privileges available to the application process compared with running it as an administrator.



\### systemd service



systemd manages the API process. The unit file sets the service user, group, working directory, startup command, and restart policy. `Restart=on-failure` asks systemd to restart the application after an unsuccessful process exit, with a five-second delay.



\### Nginx reverse proxy



Nginx listens on HTTP port 80 and forwards incoming requests to Uvicorn at `127.0.0.1:8000`. Uvicorn is bound to the loopback interface, so the application is reached through Nginx rather than being exposed directly on the VM's network interface.



\---



\## 4. Commands Used



The following are the principal commands used during implementation and verification. Some commands were run with `sudo` or as the `deploy` user as appropriate.



| Task | Command | Purpose |

|---|---|---|

| Install venv support | `sudo apt install python3.12-venv` | Install the missing Python virtual-environment support package. |

| Create virtual environment | `sudo -u deploy python3 -m venv /opt/linuxops-api/.venv` | Create the application's isolated Python environment. |

| Install dependencies | `/opt/linuxops-api/.venv/bin/pip install -r /opt/linuxops-api/requirements.txt` | Install FastAPI and Uvicorn into the virtual environment. |

| Register service changes | `sudo systemctl daemon-reload` | Make systemd read the installed unit file. |

| Enable and start API | `sudo systemctl enable --now linuxops-api` | Enable startup at boot and start the service immediately. |

| Inspect service | `systemctl status linuxops-api --no-pager` | Verify whether the API service is running and enabled. |

| Test restart behavior | `sudo systemctl kill --signal=SIGKILL linuxops-api` | Simulate an unexpected termination of the service's main process. |

| Inspect application logs | `sudo journalctl -u linuxops-api -n 30 --no-pager` | Review recent service and application log entries. |

| Validate Nginx config | `sudo nginx -t` | Check Nginx configuration syntax. |

| Reload Nginx | `sudo systemctl reload nginx` | Apply the reverse-proxy configuration. |

| Test VM endpoints | `curl -i http://127.0.0.1/health` and `curl -i http://127.0.0.1/info` | Verify HTTP responses through Nginx on the VM. |

| Test from Windows | `curl.exe -i http://127.0.0.1:8080/health` and `curl.exe -i http://127.0.0.1:8080/info` | Verify access from the host through the VirtualBox NAT port forward. |

| Reboot VM | `sudo reboot` | Verify service startup after the Ubuntu VM boots again. |



Command Reference: Linux Command Reference



\---



\## 5. Expected vs. Actual Output



\### FastAPI `/health` endpoint



\*\*Expected:\*\*

\- HTTP status `200 OK`.

\- JSON response indicating that the application is healthy.



\*\*Actual:\*\*



```text

HTTP/1.1 200 OK

Server: nginx/1.24.0



{"status":"ok"}

```



\*\*Notes:\*\* The endpoint returned the expected response through Nginx on the VM and from the Windows host using `http://127.0.0.1:8080/health`.



\*\*Test Status:\*\* `Passed`



\### FastAPI `/info` endpoint



\*\*Expected:\*\*

\- HTTP status `200 OK`.

\- Application name, version, and Python version in the JSON response.



\*\*Actual:\*\*



```text

HTTP/1.1 200 OK

Server: nginx/1.24.0



{"app":"LinuxOps API","version":"1.0.0","python\_version":"3.12.3"}

```



\*\*Notes:\*\* The endpoint returned the expected application metadata. The Python version reported by the running application was `3.12.3`. The endpoint was verified from the VM and from the Windows host through the NAT port forward.



\*\*Test Status:\*\* `Passed`



\### systemd service state



\*\*Expected:\*\*

\- The unit is loaded and enabled.

\- The service state is `active (running)`.

\- The process runs as the `deploy` user.



\*\*Actual:\*\*



```text

Loaded: loaded (/etc/systemd/system/linuxops-api.service; enabled)

Active: active (running)

```



After the VM was booted again, systemd started the service and Uvicorn reported that application startup was complete and it was listening on `127.0.0.1:8000`.



\*\*Notes:\*\* The service was confirmed active before and after the VM reboot. The service is configured to run as `deploy`.



\*\*Test Status:\*\* `Passed`



\### systemd restart behavior



\*\*Expected:\*\*

\- An unexpected failure of the service's main process should cause systemd to restart it after the configured five-second delay.

\- The service should return to `active (running)`.



\*\*Actual:\*\*



The `systemctl kill` command printed an auxiliary-process message: `Failed to kill unit ... auxiliary processes: Invalid argument`.



The journal nevertheless confirmed that the main process was terminated with `SIGKILL` (`status=9/KILL`). systemd marked the service failed, scheduled a restart after five seconds, and started a new Uvicorn process.



The journal showed restart counter `1`, and the service returned to `active (running)`.



\*\*Notes:\*\* The test demonstrated successful recovery of the main application process. The auxiliary-process warning is recorded rather than omitted; it did not prevent the main-process failure and restart test from succeeding.



\*\*Test Status:\*\* `Passed with command warning`



\### Nginx configuration and reverse proxy



\*\*Expected:\*\*

\- `nginx -t` should report valid syntax and a successful configuration test.

\- Requests to port 80 should be proxied to `127.0.0.1:8000`.



\*\*Actual:\*\*



```text

syntax is ok

test is successful

```



The Nginx service was reloaded. Requests to `/health` and `/info` returned HTTP `200 OK` through Nginx.



\*\*Notes:\*\* The Windows host also received the expected API responses at `http://127.0.0.1:8080/health` and `http://127.0.0.1:8080/info`, using the configured VirtualBox NAT forwarding from host port `8080` to guest port `80`.



\*\*Test Status:\*\* `Passed`



\### Startup after VM reboot



\*\*Expected:\*\*

\- After Ubuntu boots, the enabled `linuxops-api` systemd service should start automatically.



\*\*Actual:\*\*



The VM was rebooted with `sudo reboot`, which closed the SSH session. The VM was subsequently started from VirtualBox Manager.



After reconnecting over SSH, `systemctl status linuxops-api --no-pager` showed `enabled` and `active (running)`. The journal showed systemd starting the service after the new boot, followed by Uvicorn startup completion.



\*\*Notes:\*\* This verifies automatic API service startup after the guest OS boots. It does not claim that VirtualBox itself automatically powers on the VM.



\*\*Test Status:\*\* `Passed`



\---



\## 6. Configuration Details



| File / Setting | Change | Reason |

|---|---|---|

| `/opt/linuxops-api/` | Application deployment directory owned by `deploy:deploy`; virtual environment stored in `.venv/`. | Keep application files and dependencies in a dedicated location owned by the service account. |

| `app/main.py` | Added FastAPI application with `/health` and `/info` endpoints. | Provide health and application information endpoints. |

| `app/requirements.txt` | Declared `fastapi` and `uvicorn\[standard]`. | Define the Python application dependencies. |

| `systemd/linuxops-api.service` | Added a systemd unit using `User=deploy`, `Group=deploy`, the application working directory, Uvicorn startup command, `Restart=on-failure`, and `RestartSec=5`. | Run and supervise the API without using root privileges. |

| `/etc/systemd/system/linuxops-api.service` | Installed the project unit file on the VM, then reloaded systemd and enabled the service. | Make the service available to systemd and start it at boot. |

| `nginx/linuxops-api` | Added an HTTP server configuration that proxies requests to `http://127.0.0.1:8000`. | Expose the API through Nginx on port 80. |

| `/etc/nginx/sites-enabled/` | Enabled the `linuxops-api` site and removed the `default` site symlink. | Ensure requests are handled by the LinuxOps reverse-proxy site. |



Configuration files in the repository:

\- systemd service unit

\- Nginx site configuration



\---



\## 7. Screenshots and Evidence



All eight evidence files are stored under `evidence/sprint-03/`.



| Evidence | File | What It Demonstrates |

|---|---|---|

| FastAPI endpoints | `evidence/sprint-03/01-fastapi-endpoints.png` | The API endpoints and their responses during the initial application test. |

| Virtual environment and application files | `evidence/sprint-03/02-venv-and-app-files.png` | The application files and Python virtual environment. |

| systemd service status | `evidence/sprint-03/03-systemd-service-status.png` | The service loaded, enabled, and running. |

| systemd restart test | `evidence/sprint-03/04-systemd-restart-test.png` | The main process failure and subsequent systemd restart. |

| Nginx reverse proxy | `evidence/sprint-03/05-nginx-reverse-proxy.png` | The Nginx reverse-proxy configuration and validation. |

| Nginx API response | `evidence/sprint-03/06-nginx-api-response.png` | Successful API response through Nginx. |

| VM reboot verification | `evidence/sprint-03/07-vm-reboot-verification.png` | The API service running after the Ubuntu VM booted again. |

| journalctl logs | `evidence/sprint-03/08-journalctl-logs.png` | Service startup, restart, request, shutdown, and post-boot log entries. |



\---



\## 8. Troubleshooting Notes



\*\*Problem:\*\* Creating the Python virtual environment initially failed because `ensurepip` was unavailable.



\*\*Fix:\*\* Installed `python3.12-venv`, then created the virtual environment again.



\*\*Log:\*\* No separate Sprint 3 troubleshooting log was created.



\*\*Problem:\*\* The systemd restart test printed an error about signaling auxiliary processes.



\*\*Fix:\*\* Reviewed the journal and confirmed that the main process was killed, systemd scheduled a restart, and a new process started successfully.



\*\*Log:\*\* `journalctl -u linuxops-api` output is captured in `evidence/sprint-03/08-journalctl-logs.png`.



\*\*Problem:\*\* The SSH connection closed during the VM reboot, and a VirtualBox application error dialog appeared on the Windows host.



\*\*Fix:\*\* Started the VM from VirtualBox Manager, reconnected through SSH, and verified that the enabled API service was active.



\*\*Log:\*\* Post-boot service status and journal evidence are captured in `evidence/sprint-03/07-vm-reboot-verification.png` and `evidence/sprint-03/08-journalctl-logs.png`.



\*\*Troubleshooting Log:\*\* No separate Sprint 3 troubleshooting log has been created.



\---



\## 9. Deliverables Checklist



\- \[x] FastAPI application with `/health` and `/info` endpoints.

\- \[x] Python virtual environment and application dependencies.

\- \[x] Dedicated non-root `deploy` service account used by the application.

\- \[x] systemd unit configured, enabled, and tested.

\- \[x] Restart-on-failure behavior tested and verified in the journal.

\- \[x] Nginx reverse proxy configured and validated.

\- \[x] API endpoints verified from the Windows host through the VM.

\- \[x] Service startup verified after the Ubuntu VM booted again.

\- \[x] Eight Sprint 3 evidence screenshots captured and added to the repository.

\- \[x] Sprint 3 report reviewed and committed.

\- \[x] README updated to reflect Sprint 3 completion.



\---



\## 10. Final Reflection



The sprint connected the application layer to the Linux service-management and web-server layers. A key result was verifying the complete request path from the Windows host through VirtualBox NAT, Nginx, and Uvicorn to FastAPI. Running the application as the dedicated `deploy` user provided a practical example of reducing application privileges.



The virtual-environment setup required installing the Ubuntu package that provides `ensurepip`. The restart test also showed why service logs matter: the command displayed an auxiliary-process warning, but the journal provided evidence that the main process was terminated and restarted successfully. The VM reboot test reinforced the distinction between starting a guest VM and starting services automatically inside the guest OS.



For future work, tests should continue to record both command output and service logs so that warnings are not mistaken for total test failure or silently ignored.



\---



\## 11. Outstanding Work and Next Steps



No outstanding Sprint 3 deliverables remain. The following activities are planned for Sprint 4.



| Planned Item | Reason / Current Status | Planned Sprint |

|---|---|---|

| Implement monitoring for CPU, memory, disk, and service health | Monitoring implementation has not started. | Sprint 4 |

| Run and document controlled incident simulations | The planned incident scenarios have not yet been performed. | Sprint 4 |



\---



\## 12. Sprint Conclusion



\*\*Overall Status:\*\* `Completed`



\*\*Summary:\*\*



The LinuxOps FastAPI application was deployed on Ubuntu Server using a Python virtual environment and the dedicated non-root `deploy` account. systemd manages the application and successfully restarted its main process after a simulated failure. Nginx was configured as a reverse proxy, and both API endpoints returned HTTP 200 responses from the Windows host through VirtualBox NAT.



Service startup after the Ubuntu VM booted again was verified with systemd status and journal logs. The implementation, verification activities, eight evidence screenshots, Sprint 3 report, and README update have all been completed and committed to the `sprint-03-application-deployment` branch.



Sprint 3 is complete. CPU, memory, disk, and service monitoring, along with controlled incident simulations, are planned for Sprint 4.
