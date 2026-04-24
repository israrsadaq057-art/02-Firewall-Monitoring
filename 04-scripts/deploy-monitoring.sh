#!/bin/bash
# ============================================
# Firewall Monitoring Deployment Script
# Author: Israr Sadaq
# ============================================

echo "========================================="
echo "   FIREWALL MONITORING DEPLOYMENT"
echo "========================================="

# Create docker-compose.yml
cat > docker-compose.yml << 'EOF'
version: '3.8'

services:
  prometheus:
    image: prom/prometheus:latest
    container_name: prometheus
    ports:
      - "9090:9090"
    volumes:
      - ./01-prometheus-config/prometheus.yml:/etc/prometheus/prometheus.yml
      - ./03-alert-rules/alert-rules.yml:/etc/prometheus/alert-rules.yml
    command:
      - '--config.file=/etc/prometheus/prometheus.yml'
    restart: always

  grafana:
    image: grafana/grafana:latest
    container_name: grafana
    ports:
      - "3000:3000"
    environment:
      - GF_SECURITY_ADMIN_USER=admin
      - GF_SECURITY_ADMIN_PASSWORD=admin
    volumes:
      - ./02-grafana-dashboards:/etc/grafana/provisioning/dashboards
    restart: always
EOF

# Start containers
echo "Starting Prometheus and Grafana..."
docker-compose up -d

# Install node_exporter on firewall (run on firewall machine)
echo ""
echo "To install node_exporter on your firewall, run:"
echo "wget https://github.com/prometheus/node_exporter/releases/download/v1.7.0/node_exporter-1.7.0.linux-amd64.tar.gz"
echo "tar xvf node_exporter-1.7.0.linux-amd64.tar.gz"
echo "sudo mv node_exporter-1.7.0.linux-amd64/node_exporter /usr/local/bin/"
echo ""
echo "Then create systemd service:"
echo "sudo vi /etc/systemd/system/node_exporter.service"
echo ""
echo "Start node_exporter:"
echo "sudo systemctl daemon-reload"
echo "sudo systemctl enable node_exporter"
echo "sudo systemctl start node_exporter"

echo ""
echo "========================================="
echo "   DEPLOYMENT COMPLETE"
echo "========================================="
echo "Grafana: http://localhost:3000 (admin/admin)"
echo "Prometheus: http://localhost:9090"