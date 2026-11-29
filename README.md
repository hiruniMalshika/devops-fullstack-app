# Production-Grade Multi-Environment DevOps Pipeline & Observability Stack

End-to-end automated CI/CD deployment pipeline, Infrastructure as Code (IaC), reverse proxy networking with automated SSL, and full-stack observability for a containerized Node.js, React, and PostgreSQL application on AWS EC2.

---

## System Architecture

```mermaid
flowchart TD
    Dev[Developer Push: dev / qa / main] --> GHA[GitHub Actions CI/CD]
    GHA -->|Build, Scan & Push| GHCR[(GitHub Container Registry)]
    GHA -->|SSH Deploy| EC2[AWS EC2 - Ubuntu 24.04]

    subgraph EC2_Host [AWS EC2 Instance - Provisioned via Terraform]
        Nginx[Nginx Reverse Proxy + Let's Encrypt SSL]
        
        Nginx -->|hiruni-dev.duckdns.org| DevStack[Dev Stack :3001]
        Nginx -->|hiruni-qa.duckdns.org| QAStack[QA Stack :3002]
        Nginx -->|hiruni-prod.duckdns.org| ProdStack[Prod Stack :3000]
        Nginx -->|hiruni-monitor.duckdns.org| Grafana[Grafana :3005]

        Prom[Prometheus :9090] --> NodeExp[Node Exporter]
        Prom --> cAdv[cAdvisor]
        Grafana --> Prom
    end

    Grafana -->|Alerting Rules| TG[Telegram Bot Notifications]
```
## Live Environments

| Environment | URL | Branch Trigger | Host Port |
| :--- | :--- | :--- | :--- |
| **Development** | https://hiruni-dev.duckdns.org | `dev` | `3001` |
| **QA / Staging** | https://hiruni-qa.duckdns.org | `qa` | `3002` |
| **Production** | https://hiruni-prod.duckdns.org | `main` (Manual Approval) | `3000` |
| **Monitoring** | https://hiruni-monitor.duckdns.org | Isolated Stack | `3005` |

---

## Tech Stack & DevOps Tooling

* **Application:** Node.js, React, PostgreSQL 16 (Alpine)
* **Containerization:** Multi-stage Dockerfiles, Docker Compose (isolated project namespaces)
* **CI/CD:** GitHub Actions, GitHub Container Registry (GHCR), Environment Protection Rules
* **Infrastructure as Code:** Terraform (AWS EC2, Security Groups, Key Pairs, User Data bootstrapping)
* **Networking & Security:** Nginx Reverse Proxy, DuckDNS, Certbot / Let's Encrypt HTTPS, Non-root container users, Swap memory optimization
* **Observability & Alerting:** Prometheus, Grafana, Node Exporter, cAdvisor, Telegram Bot API Alerts

---

## Key Features Implemented

1. **Automated Environment Promotion:** Pushing to `dev` or `qa` triggers automated container builds and deployments. Merging to `main` enforces a GitHub Environment approval gate before deploying to Production.
2. **Zero Port Collisions:** Isolated Docker Compose project names (`devops-dev`, `devops-qa`, `devops-prod`) with dynamic port mapping (`APP_PORT`) bound strictly to `127.0.0.1` behind Nginx.
3. **Infrastructure as Code:** Reproducible AWS infrastructure under `terraform/` that bootstraps Docker, Nginx, and Certbot automatically on instance launch.
4. **Proactive Monitoring & Incident Alerting:** Real-time host (CPU/RAM/Disk) and container metrics visualized in Grafana, integrated with Telegram Bot alerts for high memory consumption (`>90%`) and container downtime.

---

### Step 4: Final Commit & Push කරන්න

ඔයාගේ `nginx/devops-app.conf`, `monitoring/`, `terraform/`, සහ `README.md` files ටික GitHub එකට push කරන්න:

```bash
git add .
git commit -m "docs: add architecture diagram, monitoring configs, and production README"
git push origin main