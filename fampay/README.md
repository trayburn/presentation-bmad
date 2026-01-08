# FamPay

Privacy-first P2P payment platform for families.

## Project Structure

```
fampay/
├── api-gateway/          # GCP API Gateway configuration
├── services/             # Backend microservices
│   ├── family/          # User/Family management
│   ├── request/         # Money request lifecycle
│   ├── approval/        # Approval workflows & PIN verification
│   ├── payment/         # Stripe Connect payments
│   └── notification/    # Multi-channel notifications (SMS/Email/Push)
├── frontend/
│   ├── web/             # Vue 3 PWA
│   └── mobile/          # Capacitor + Vue 3
├── packages/
│   └── shared/          # Shared types and utilities
├── terraform/           # Infrastructure as Code
└── docker-compose.yaml  # Local development environment
```

## Prerequisites

- Node.js 20+
- npm 10+
- Docker & Docker Compose
- Google Cloud SDK (for deployment)
- Terraform 1.5+ (for infrastructure)

## Getting Started

### 1. Clone and Install

```bash
git clone <repository-url>
cd fampay
npm install
```

### 2. Configure Environment

```bash
cp .env.example .env
# Edit .env with your configuration
```

### 3. Start Local Services

```bash
# Start databases, Redis, and Pub/Sub emulator
npm run dev:services

# In separate terminals, start individual services:
cd services/family && npm run dev
cd services/request && npm run dev
# ... etc
```

### 4. Start Frontend

```bash
cd frontend/web && npm run dev
```

## Development

### Available Scripts

| Command | Description |
|---------|-------------|
| `npm run build` | Build all packages |
| `npm run test` | Run all tests |
| `npm run lint` | Lint all code |
| `npm run lint:fix` | Fix lint issues |
| `npm run format` | Format code with Prettier |
| `npm run typecheck` | TypeScript type checking |
| `npm run dev:services` | Start Docker services |
| `npm run dev:services:stop` | Stop Docker services |

### Service Ports (Local Development)

| Service | Port | Database Port |
|---------|------|---------------|
| Family | 3001 | 5432 |
| Request | 3002 | 5433 |
| Approval | 3003 | 5434 |
| Payment | 3004 | 5435 |
| Notification | 3005 | 5436 |
| Redis | - | 6379 |
| Pub/Sub Emulator | - | 8085 |

## Architecture

- **Event-Driven Microservices**: Services communicate via GCP Pub/Sub
- **Database Per Service**: Each service owns its PostgreSQL database
- **Multi-Channel Notifications**: SMS (Twilio), Email (SendGrid), Push (FCM)
- **Payments**: Stripe Connect with instant payouts

## Deployment

### CI/CD (Cloud Build)

Push to `main` triggers automated deployment:
1. Lint, typecheck, and test
2. Build Docker images
3. Push to Artifact Registry
4. Deploy to Cloud Run

### Infrastructure (Terraform)

```bash
cd terraform

# Development
terraform init
terraform plan -var-file=environments/dev.tfvars
terraform apply -var-file=environments/dev.tfvars

# Production
terraform plan -var-file=environments/prod.tfvars
terraform apply -var-file=environments/prod.tfvars
```

## Documentation

- [Architecture Decision Document](../_bmad-output/planning-artifacts/architecture-fampay-2026-01-07.md)
- [Product Requirements Document](../_bmad-output/planning-artifacts/prd-fampay-2026-01-07.md)
- [Epics & Stories](../_bmad-output/planning-artifacts/epics.md)

## License

Private - All rights reserved
