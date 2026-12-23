# Linux Infrastructure and Automation Lab

## Project Overview

A hands-on DevOps foundational project focused on building, securing, monitoring and troubleshooting a Linux-based infrastructure environment.

I developed this project to strengthen my understanding of Linux administration, networking, Bash scripting and infrastructure management through practical implementation and controlled failure scenarios.

## Technologies Used

- Ubuntu Linux
- macOS
- UTM Virtualization
- Nginx
- Apache
- Python HTTP Server
- Bash Scripting
- SSH and SCP
- UFW Firewall
- Cron
- Git and GitHub

## Infrastructure Architecture

```text
Mac Host
│
├── SSH Client
│   └── 127.0.0.1:2222
│            │
│       NAT Port Forwarding
│            │
│            ▼
│   Ubuntu VM (10.0.2.15)
│   ├── SSH Server :22
│   ├── UFW Firewall
│   ├── Nginx Load Balancer :80
│   │       │
│   │       ├── Apache Backend
│   │       │   127.0.0.1:8080
│   │       │
│   │       └── Mac Backend
│   │           10.0.2.2:8082
│   │
│   └── Bash Monitoring + Cron
│
└── Python HTTP Server :8082
```

## Implemented Features

### 1. Linux Administration

- Inspected CPU, memory, disk usage and running processes.
- Managed system services using systemctl.
- Created users and groups with role-based permissions.
- Implemented file ownership, SetGID and umask.
- Applied the principle of least privilege.

### 2. Networking and Remote Administration

- Investigated IP addresses, network interfaces and routing tables.
- Configured NAT port forwarding for remote SSH access.
- Implemented SSH key-based authentication.
- Transferred configuration files and scripts using SCP.
- Diagnosed connectivity issues using curl, ping, nc and ss.

### 3. Reverse Proxy and Load Balancing

- Configured Apache as a local backend server.
- Configured a Python HTTP server on macOS as a second backend.
- Implemented Nginx as a reverse proxy and round-robin load balancer.
- Tested backend failure and automatic recovery.
- Configured custom 404 error handling.

### 4. Infrastructure Security

- Reviewed UFW firewall policies.
- Restricted incoming connections to required services.
- Allowed SSH and HTTP access through ports 22 and 80.
- Restricted direct external access to backend ports.
- Implemented separate developer and operator access permissions.

### 5. Automated Monitoring

Developed Bash scripts to monitor:

- Disk utilization
- Memory utilization
- System service availability
- Load balancer availability
- Individual backend HTTP responses

Integrated these checks into a monitoring script with timestamped logging and configurable alert thresholds.

Configured cron to execute infrastructure health checks every minute.

## Troubleshooting and Incident Response

### Incident 1: SSH Connectivity Failure

**Problem:** I was unable to establish a direct SSH connection from my Mac to the Ubuntu virtual machine.

**Investigation:** I checked the VM's IP address, verified that SSH was listening on port 22 and tested connectivity using ping and nc.

**Root Cause:** The Ubuntu VM was operating behind a virtual NAT network, preventing direct incoming connections from the host in this configuration.

**Resolution:** I configured a TCP port forwarding rule from Mac port 2222 to Ubuntu port 22.

**Result:** Successfully established remote SSH access and subsequently configured key-based authentication.

### Incident 2: SSH Key Authentication

**Problem:** SSH continued requesting the Ubuntu account password despite configuring SSH keys.

**Root Cause:** I mistakenly specified the public key instead of the private key when initiating the SSH connection.

**Resolution:** I corrected the SSH command to use the private key.

**Lesson Learned:** The private key remains on the client, while the public key is stored in the remote server's authorized_keys file.

### Incident 3: Backend Server Failure

**Problem:** Simulated an outage by stopping the Mac backend server.

**Investigation:** Tested individual backend endpoints, checked the load balancer responses and inspected Nginx error logs.

**Observed Error:**

```text
connect() failed (111: Connection refused)
while connecting to upstream
```

**Result:** Nginx continued serving requests through the healthy Apache backend. After restarting the Mac backend, normal load balancing resumed.

**Lesson Learned:** Backend redundancy improves application availability, but the load balancer itself remains a single point of failure.

## Monitoring Scripts

| Script | Purpose |
|---|---|
| disk-alert.sh | Monitors disk utilization |
| memory-alert.sh | Monitors memory availability |
| service-monitor.sh | Checks system service health |
| infrastructure-monitor.sh | Performs integrated infrastructure health checks |

## Key Learning Outcomes

- Linux system administration and access management
- Network troubleshooting and NAT port forwarding
- Secure remote server administration
- Reverse proxy and load balancing
- Backend failover and recovery
- Firewall configuration
- Bash scripting and scheduled automation
- Log analysis and root cause investigation

## Project Limitations

This project is designed as a local learning environment rather than a production deployment.

Both operating environments run on the same physical machine. The Python HTTP server is intended for development and testing, and the Nginx load balancer remains a single point of failure.

## Future Improvements

- Automated CI/CD using GitHub Actions
- Containerization using Docker
- Cloud deployment using AWS
- Infrastructure provisioning using Terraform
- Container orchestration using Kubernetes
- Monitoring using Prometheus and Grafana

## Author

Sewanty Upreti

Built as part of my hands-on DevOps and cloud infrastructure learning journey.
