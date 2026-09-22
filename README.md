# Internal Operations & Cloud Automation Suite

An automated deployment, containerization, and infrastructure management workflow built to support enterprise supply-chain portals and internal business operations.

## Architecture & Tech Stack
- **Runtime:** Node.js (Express)
- **Containerization:** Docker (Multi-stage build)
- **CI/CD Orchestration:** GitHub Actions
- **Cloud Infrastructure:** AWS EC2, S3, CloudWatch
- **Scripting:** Bash Automation

## Highlights
- **Automated CI/CD:** Code push triggers Docker build, vulnerability checks, and automated SSH-based zero-downtime deployment to production EC2 instances.
- **S3 Snapshot Automation:** Shell script scheduled via cron for daily encrypted database backups synced directly to AWS S3 buckets with lifecycle retention cleanup.
- **Monitoring:** CloudWatch metric triggers configured for container status, CPU thresholds, and memory allocation.
