\# Firewall Monitoring System



\## Author: Israr Sadaq | CCNA | CCNP (In Progress)



\## Overview

Complete monitoring solution for enterprise firewall using Prometheus, Grafana, and Node Exporter.



\## Architecture



```

Firewall (iptables) → Node Exporter → Prometheus → Grafana → Dashboard

↓ ↓ ↓

System metrics Time-series Visualization

(CPU, RAM, Disk) Database \& Alerts



```



\## What We Monitor



| Category | Metrics |

|----------|---------|

| \*\*Traffic\*\* | Bandwidth (bps), packets per second, active connections |

| \*\*Security\*\* | Dropped packets, blocked IPs, port scans, SSH brute force |

| \*\*System\*\* | CPU, RAM, Disk, Temperature, Uptime |

| \*\*VPN\*\* | Active users, VPN traffic |

| \*\*NAT\*\* | Connection tracking table usage |



\## Components



| Component | Port | Purpose |

|-----------|------|---------|

| Node Exporter | 9100 | System metrics collection |

| Prometheus | 9090 | Time-series database |

| Grafana | 3000 | Dashboard visualization |



\## Quick Start



\### Install Node Exporter on Firewall

`

wget https://github.com/prometheus/node\_exporter/releases/download/v1.7.0/node\_exporter-1.7.0.linux-amd64.tar.gz

tar xvf node\_exporter-1.7.0.linux-amd64.tar.gz

sudo mv node\_exporter-1.7.0.linux-amd64/node\_exporter /usr/local/bin/

sudo useradd -rs /bin/false node\_exporter

sudo vi /etc/systemd/system/node\_exporter.service



\## Start Prometheus and Grafana (Docker)

docker-compose up -d

\## Access Grafana

URL: http://localhost:3000

Login: admin / admin



\## Repository Structure



```

02-Firewall-Monitoring/

├── 01-prometheus-config/

│   └── prometheus.yml

├── 02-grafana-dashboards/

│   └── firewall-dashboard.json

├── 03-alert-rules/

│   └── alert-rules.yml

├── 04-scripts/

│   ├── deploy-monitoring.sh

│   └── firewall-log-exporter.sh

├── 05-documentation/

│   └── monitoring-guide.md

├── 06-diagrams/

│   └── monitoring-architecture.html

└── README.md



```

\## GitHub Repository

https://github.com/israrsadaq057-art/firewall-monitoring



\## Contact

Email: israrsadaq057@gmail.com



Phone: +49 15215267799

