  ## Campus Driver App — AWS Infrastructure

This document describes a **conceptual AWS hosting architecture** for the Campus Driver App backend and supporting services.

- Product behavior and UX: see [`./prd.md`](./prd.md)
- Frontend design: see [`./frontend.md`](./frontend.md)
- Backend design: see [`./backend.md`](./backend.md)
- API design: see [`./api.md`](./api.md)

---

## 1. Overview

- **Goal:** Provide a clear picture of how the backend runs on AWS, which services are involved, and how environments are separated.
- **Scope:** High-level design only (no full IaC templates); enough detail for DevOps, backend, and security reviews.

At a high level:

- A **containerized Node.js backend** runs on **ECS Fargate** behind an **Application Load Balancer (ALB)**.
- A **PostgreSQL database** runs on **Amazon RDS** in private subnets.
- **S3 buckets** store user uploads (e.g. driver license images).
- The mobile app talks to the backend via HTTPS (`https://${API_BASE_URL}/v1`) and WebSockets (`wss://${API_BASE_URL}`).

---

## 2. Environments

We maintain at least two AWS environments:

- **Development (dev)**
  - Lower resource sizes and relaxed scaling thresholds.
  - Used for integration testing and internal QA.
  - Can share an AWS account with other non‑production workloads, but should live in its own VPC.
- **Production (prod)**
  - Higher availability and stricter IAM policies.
  - Separate RDS instance and S3 buckets from dev.
  - Tighter monitoring, alarms, and backup policies.

Each environment has its own:

- VPC and subnets.
- ECS cluster and services.
- RDS instance.
- S3 buckets.
- Parameter/secret storage (e.g. AWS Systems Manager Parameter Store or Secrets Manager).

---

## 3. Core AWS Architecture

### 3.1 High-level components

- **VPC**
  - Private network for app and database.
  - At least two **availability zones** for resilience.
- **Subnets**
  - **Public subnets**: contain the ALB and NAT gateways.
  - **Private subnets**: contain ECS tasks and the RDS database.
- **Security groups**
  - ALB SG: allows inbound HTTPS from the internet, forwards to ECS tasks.
  - App SG: allows inbound from ALB SG only; outbound to RDS, S3, and internet via NAT.
  - DB SG: allows inbound from App SG only on PostgreSQL port.

### 3.2 Compute: ECS Fargate

- Backend code is built into a **Docker image** and stored in **ECR (Elastic Container Registry)**.
- An **ECS Fargate service** runs one or more tasks (containers) per environment.
- The service is wired to an **Application Load Balancer**:
  - ALB terminates HTTPS.
  - ALB routes traffic to ECS tasks on a target group.
- Scaling:
  - Min tasks: 1–2 in dev, 2+ in prod.
  - Auto-scaling based on CPU/Memory or request count if enabled.

### 3.3 Data: RDS PostgreSQL

- Each environment has its own **RDS PostgreSQL instance**:
  - Multi‑AZ deployment in production.
  - Automated backups with a defined retention period.
- Database is deployed in **private subnets** only and not publicly accessible.
- App connects using a connection string injected via environment variables / secrets.

### 3.4 Storage: S3

- At least one **private S3 bucket** per environment for:
  - Driver license images and other user uploads.
- Access is controlled via IAM roles attached to ECS tasks.
- Backend generates **pre‑signed URLs** for temporary access from admins/reviewers, as described in `./backend.md`.

---

## 4. Networking & Security

### 4.1 Public vs private network

- **Public-facing**:
  - ALB with a DNS name (e.g. `api.campus-driver-app.xmum-codingclub.com`).
  - ALB is reachable from the internet over HTTPS (port 443).
- **Private**:
  - ECS tasks and RDS live in private subnets and are not directly exposed to the internet.
  - Outbound internet access (for external APIs, package downloads, etc.) goes through **NAT gateways**.

### 4.2 IAM and roles

- **ECS Task Role**
  - Permissions to:
    - Read/write specific S3 buckets.
    - Read secrets/parameters (DB credentials, Firebase keys) from Secrets Manager or Parameter Store.
- **CI/CD Role**
  - Permissions to:
    - Push images to ECR.
    - Update ECS services/task definitions.
  - No direct access to production data.

### 4.3 Certificates and HTTPS

- HTTPS is terminated at the **Application Load Balancer**.
- Certificates are managed via **AWS Certificate Manager (ACM)**.
- DNS records (e.g. `api.campus-driver-app.xmum-codingclub.com`) point to the ALB.

---

## 5. CI/CD & Deployment

### 5.1 Build & deploy flow

High-level flow (tooling such as GitHub Actions, GitLab CI, or similar can be used):

1. Developer pushes to main or a release branch.
2. CI pipeline:
   - Runs tests and linters.
   - Builds the backend Docker image.
   - Pushes the image to **ECR**.
   - Updates the ECS task definition and service for the target environment.
3. ECS gradually replaces old tasks with new ones (rolling deployment).

### 5.2 Configuration management

- Environment-specific settings are provided via:
  - **Environment variables** on the ECS task definition (e.g. `API_BASE_URL`, `APP_DOMAIN`).
  - Secure values (DB passwords, Firebase secrets) in:
    - AWS Systems Manager Parameter Store, or
    - AWS Secrets Manager.
- The app reads these values on startup and uses them for:
  - Database connections (see `./backend.md`).
  - External integrations (Firebase Admin, FCM).
  - Domain configuration (`APP_DOMAIN`) as described in `./backend.md`.

---

## 6. Observability & Operations

### 6.1 Logging & metrics

- **CloudWatch Logs**
  - ECS tasks stream stdout/stderr to CloudWatch.
  - Logs are grouped by service and environment.
- **CloudWatch Metrics & Alarms**
  - ECS task CPU/memory utilization.
  - ALB 5xx error rates and latency.
  - RDS CPU, connections, and storage.
  - Alarms notify the team (e.g. via email/Slack) on sustained issues.

### 6.2 Health checks

- ALB performs health checks against a backend endpoint (e.g. `/health`).
- ECS automatically replaces unhealthy tasks.

### 6.3 Backups & recovery

- **RDS automated backups** with regular snapshots.
- **Point‑in‑time recovery** enabled for production.
- Periodic verification of restore procedures (e.g. restoring to a test instance).

---

## 7. Relationship to Other Docs

- [`./backend.md`](./backend.md) focuses on **application-level backend design** (data model, auth, business rules).
- [`./api.md`](./api.md) describes **HTTP and realtime API contracts**.
- This document describes **where and how** the backend and its data run on AWS.

If details in this document change (e.g. moving from ECS to another compute platform), update any related configuration notes in [`./backend.md`](./backend.md) and [`./api.md`](./api.md) accordingly.

