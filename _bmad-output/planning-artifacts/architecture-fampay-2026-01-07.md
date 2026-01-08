---
stepsCompleted: [1, 2, 3, 4, 5]
inputDocuments:
  - '_bmad-output/planning-artifacts/product-brief-presentation-bmad-2026-01-07.md'
  - '_bmad-output/planning-artifacts/prd-fampay-2026-01-07.md'
  - '_bmad-output/analysis/brainstorming-session-2026-01-07.md'
workflowType: 'architecture'
project_name: 'FamPay'
user_name: 'Tim'
date: '2026-01-07'
---

# Architecture Decision Document: FamPay

## Executive Summary

FamPay is a privacy-first P2P payment platform for families built on event-driven microservices architecture. The system prioritizes multi-channel accessibility (voice, SMS, email, app), instant liquidity (<30 seconds), and zero surveillance—funded by transparent transaction fees rather than data harvesting.

---

## Architecture Decisions

### ADR-001: Payment Rails Strategy

**Decision:** Partner with Stripe Connect for payment processing  
**Status:** Accepted  
**Context:** FamPay needs to move money between family members with instant availability. Building our own payment rails requires money transmission licenses in 50 states (12-18 month process).  
**Consequences:**
- ✅ Faster time to market
- ✅ Stripe handles compliance, fraud detection, KYC
- ✅ Instant payouts to debit cards available
- ⚠️ Higher per-transaction cost (~2.9% + $0.30)
- ⚠️ Dependency on Stripe's platform

---

### ADR-002: System Architecture Pattern

**Decision:** Event-driven microservices with GCP Pub/Sub  
**Status:** Accepted  
**Context:** Multi-channel inputs (voice, SMS, email) and async workflows (request → approval → payment → notification) naturally fit event-driven patterns.  
**Consequences:**
- ✅ Services scale independently
- ✅ Resilient to partial failures
- ✅ Enables <30s latency via parallel processing
- ✅ Clean separation of concerns
- ⚠️ Eventual consistency requires careful handling
- ⚠️ More operational complexity than monolith

---

### ADR-003: Technology Stack

**Decision:** Node.js + Vue + GCP PaaS  
**Status:** Accepted  
**Context:** Team preference for Node.js backend, Vue frontend. GCP as primary cloud with cloud-agnostic containers for portability.

| Layer | Technology | Rationale |
|-------|------------|-----------||
| **Backend** | Node.js (TypeScript) | Non-blocking I/O, excellent async support, Express/Fastify ecosystem |
| **Frontend** | Vue 3 + TypeScript | Reactive, lightweight, excellent DX |
| **API Gateway** | GCP API Gateway | Native GCP, auth + routing + rate limiting |
| **Event Bus** | GCP Pub/Sub | Managed messaging, scales automatically |
| **Compute** | Cloud Run | Container-based, auto-scaling, cloud-agnostic Docker |
| **Database** | Cloud SQL (PostgreSQL) | Managed Postgres, one per service |
| **Cache** | Memorystore (Redis) | Session state, rate limiting, real-time data |
| **SMS** | Twilio | Industry standard, delivery receipts |
| **Email** | SendGrid | Transactional email, tracking |
| **Voice** | Siri Shortcuts + Google Assistant | Native platform integrations |
| **Payments** | Stripe Connect | Per ADR-001 |
| **Registry** | Artifact Registry | Docker image storage |
| **Secrets** | Secret Manager | Secure credential storage |
| **Observability** | Cloud Monitoring + Cloud Trace | Metrics, logs, distributed tracing |

**Cloud-Agnostic Notes:**
- All services are Docker containers
- Pub/Sub abstraction allows swap to Kafka/RabbitMQ
- No AWS/Azure PaaS dependencies

---

## System Architecture

### High-Level Overview

```
┌─────────────────────────────────────────────────────────────────┐
│                        CHANNEL LAYER                            │
├─────────────┬─────────────┬─────────────┬─────────────┬────────┤
│ Voice       │ SMS         │ Email       │ Mobile App  │ Web    │
│ (Siri/GA)   │ (Twilio)    │ (SendGrid)  │ (Vue PWA)   │ (Vue)  │
└──────┬──────┴──────┬──────┴──────┬──────┴──────┬──────┴───┬────┘
       │             │             │             │          │
       └─────────────┴─────────────┴─────────────┴──────────┘
                                   │
                          ┌────────▼────────┐
                          │   API Gateway   │
                          │  (GCP Gateway)  │
                          └────────┬────────┘
                                   │
                          ┌────────▼────────┐
                          │    Pub/Sub      │
                          │   Event Bus     │
                          └────────┬────────┘
                                   │
       ┌───────────┬───────────┬───┴───┬───────────┬───────────┐
       ▼           ▼           ▼       ▼           ▼           ▼
┌──────────┐ ┌──────────┐ ┌──────────┐ ┌──────────┐ ┌──────────┐
│ Request  │ │ Approval │ │ Payment  │ │ Notify   │ │ Family   │
│ Service  │ │ Service  │ │ Service  │ │ Service  │ │ Service  │
├──────────┤ ├──────────┤ ├──────────┤ ├──────────┤ ├──────────┤
│ - Create │ │ - PIN    │ │ - Stripe │ │ - SMS    │ │ - Users  │
│ - Enrich │ │ - Approve│ │ - Payout │ │ - Email  │ │ - Trust  │
│ - Status │ │ - Counter│ │ - Fees   │ │ - Push   │ │ - Invite │
└────┬─────┘ └────┬─────┘ └────┬─────┘ └────┬─────┘ └────┬─────┘
     │            │            │            │            │
     ▼            ▼            ▼            ▼            ▼
  [Cloud SQL] [Cloud SQL] [Cloud SQL] [Cloud SQL] [Cloud SQL]
     │            │            │            │            │
     └────────────┴────────────┴─────┬──────┴────────────┘
                                     │
                              ┌──────▼──────┐
                              │ Memorystore │
                              │   (Redis)   │
                              └─────────────┘
```

---

## Service Definitions

### 1. Request Service
**Purpose:** Handle money request creation and lifecycle  
**Responsibilities:**
- Create requests from any channel (voice, app, web)
- Attach rich media (photos, videos, descriptions)
- Track request status (pending, approved, declined, expired)
- Emit events: `request.created`, `request.updated`, `request.expired`

**API Endpoints:**
- `POST /requests` — Create new request
- `GET /requests/{id}` — Get request details
- `GET /requests?userId={id}` — List user's requests
- `PATCH /requests/{id}` — Update request (add media, cancel)

**Database:** `requests_db` (PostgreSQL)

---

### 2. Approval Service
**Purpose:** Handle approval workflows and PIN verification  
**Responsibilities:**
- Generate secure approval links (magic links for SMS/email)
- Verify PIN for approval actions
- Support counter-offers (approve different amount)
- Emit events: `approval.approved`, `approval.declined`, `approval.countered`

**API Endpoints:**
- `POST /approvals/{requestId}/approve` — Approve request
- `POST /approvals/{requestId}/decline` — Decline request
- `POST /approvals/{requestId}/counter` — Counter-offer
- `GET /approvals/link/{token}` — Resolve magic link

**Database:** `approvals_db` (PostgreSQL)

---

### 3. Payment Service
**Purpose:** Execute payments via Stripe Connect  
**Responsibilities:**
- Process approved transfers
- Handle Stripe Connect payouts to debit cards
- Calculate and collect transaction fees
- Emit events: `payment.initiated`, `payment.completed`, `payment.failed`

**API Endpoints:**
- `POST /payments` — Initiate payment (internal only)
- `GET /payments/{id}` — Get payment status
- `POST /webhooks/stripe` — Handle Stripe webhooks

**Database:** `payments_db` (PostgreSQL)

**Stripe Integration:**
- Connect accounts for each user (onboarding flow)
- Instant payouts enabled for verified debit cards
- Platform fee collected per transaction

---

### 4. Notification Service
**Purpose:** Multi-channel notification delivery  
**Responsibilities:**
- Route notifications to user's preferred channel
- SMS via Twilio (parents)
- Email via SendGrid (grandparents)
- Push notifications (app users)
- Track delivery status and receipts
- Emit events: `notification.sent`, `notification.delivered`, `notification.read`

**API Endpoints:**
- `POST /notifications` — Send notification (internal)
- `GET /notifications?userId={id}` — List notifications

**Integrations:**
- Twilio (SMS)
- SendGrid (Email)
- Firebase Cloud Messaging (Push)

**Database:** `notifications_db` (PostgreSQL)

---

### 5. Family Service
**Purpose:** Manage users, family relationships, and trust model  
**Responsibilities:**
- User registration and profile management
- Family creation and membership
- Trust levels (family invite = elevated trust)
- Channel preferences per user (SMS vs email vs push)
- Emit events: `user.created`, `family.created`, `member.invited`, `member.joined`

**API Endpoints:**
- `POST /users` — Register user
- `GET /users/{id}` — Get user profile
- `PATCH /users/{id}/preferences` — Update channel preferences
- `POST /families` — Create family
- `POST /families/{id}/invite` — Invite member
- `GET /families/{id}/members` — List family members

**Database:** `family_db` (PostgreSQL)

---

## Event Flows

### Flow 1: Teen Requests Money from Parent

```
1. Teen: "Hey Siri, ask Mom for $50"
   └─► Siri Shortcut → API Gateway → Request Service
   
2. Request Service:
   └─► Creates request in DB
   └─► Publishes: request.created {requestId, from: Kyle, to: Mom, amount: $50}

3. Notification Service (subscribes to request.created):
   └─► Looks up Mom's channel preference → SMS
   └─► Sends SMS via Twilio: "Kyle requested $50. Tap to approve: [link]"
   └─► Publishes: notification.sent

4. Mom taps link → Approval Service:
   └─► Verifies magic link token
   └─► Presents approval UI (one-tap + PIN)
   └─► Mom approves → Publishes: approval.approved

5. Payment Service (subscribes to approval.approved):
   └─► Initiates Stripe transfer
   └─► Publishes: payment.completed

6. Notification Service (subscribes to payment.completed):
   └─► Notifies Kyle: "Mom sent you $50! [Thank Mom]"
   └─► Notifies Mom: "You sent Kyle $50"

7. Kyle taps "Thank Mom":
   └─► Notification Service sends acknowledgment to Mom
   └─► Confirmation chain complete ✅
```

### Flow 2: Grandparent Sends Birthday Money

```
1. System: Scheduled job detects Kyle's birthday tomorrow
   └─► Publishes: birthday.reminder {grandparent: Ruth, grandchild: Kyle}

2. Notification Service:
   └─► Looks up Ruth's preference → Email
   └─► Sends email: "Kyle's birthday is tomorrow! Send a gift?"

3. Ruth clicks "Send Gift" → Web UI:
   └─► Large font interface, pre-filled $50
   └─► Ruth confirms with PIN
   └─► Request Service creates pre-approved request
   └─► Publishes: request.created {preApproved: true}

4. Payment Service:
   └─► Processes immediately (pre-approved)
   └─► Publishes: payment.completed

5. Notification Service:
   └─► Kyle receives push: "Grandma Ruth sent you $50 for your birthday!"
   └─► Kyle taps "Thank Grandma"
   └─► Ruth receives email: "Kyle thanked you for the birthday gift! 🎂"
```

---

## Data Architecture

### Database Per Service
Each service owns its data with no cross-service database access.

| Service | Database | Key Tables |
|---------|----------|------------|
| Request | `requests_db` | requests, request_media, request_history |
| Approval | `approvals_db` | approval_tokens, approval_audit |
| Payment | `payments_db` | payments, stripe_accounts, fee_ledger |
| Notification | `notifications_db` | notifications, delivery_status, templates |
| Family | `family_db` | users, families, memberships, preferences |

### Shared Cache (Redis)
- Session tokens
- Rate limiting counters
- Real-time request status
- Magic link token validation

### Data Privacy
- **Minimal retention:** Transaction history only (no behavioral data)
- **No surveillance:** No spending pattern analysis, no data selling
- **Encryption:** All data encrypted at rest (Cloud SQL default)
- **PII handling:** User data encrypted, access logged

---

## Security Architecture

### Authentication
- **App/Web:** JWT tokens via Firebase Auth or Auth0
- **SMS/Email approvals:** Time-limited magic links + PIN
- **Voice:** Device-authenticated via Siri/Google Assistant

### Authorization
- Family membership verified for all transactions
- Trust levels determine transaction limits
- PIN required for all money movements

### API Security
- GCP API Gateway handles rate limiting
- All endpoints require authentication
- Webhook signatures verified (Stripe, Twilio)

---

## Scalability & Performance

### Target Metrics
- **Latency:** <30 seconds from approval to spendable funds
- **Throughput:** 10K families, ~40K transactions/month initially
- **Availability:** 99.9% uptime for core payment flow

### Scaling Strategy
- Cloud Run auto-scales based on request volume
- Pub/Sub handles burst traffic via buffering
- PostgreSQL read replicas if needed
- Redis cluster for high-traffic caching

---

## Deployment Architecture

### CI/CD Pipeline
```
GitHub → Cloud Build → Artifact Registry → Cloud Run
                ↓
         Cloud Deploy (staged rollouts)
```

### Environments
- `dev` — Development/testing
- `staging` — Pre-production validation
- `prod` — Production

### Infrastructure as Code
- Terraform for GCP resources
- Kubernetes manifests (optional, if migrating from Cloud Run)

---

## Monitoring & Observability

| Concern | Tool | Purpose |
|---------|------|---------|
| Metrics | Cloud Monitoring | Service health, latency, error rates |
| Logs | Cloud Logging | Centralized log aggregation |
| Traces | Cloud Trace | Distributed request tracing |
| Alerts | Cloud Monitoring Alerts | PagerDuty integration for incidents |
| Dashboards | Cloud Monitoring | Real-time system visibility |

### Key Metrics to Track
- Request-to-payment latency (target: <30s)
- Payment success rate (target: >99%)
- Notification delivery rate (target: >98%)
- API error rate (target: <1%)

---

## Cost Considerations

| Component | Pricing Model | Estimate (10K families) |
|-----------|---------------|-------------------------|
| Cloud Run | Per request + compute time | ~$50-100/month |
| Cloud SQL | Instance + storage | ~$100-200/month |
| Pub/Sub | Per message | ~$10-20/month |
| Memorystore | Instance size | ~$50/month |
| Twilio SMS | $0.0079/message | ~$300/month (40K msgs) |
| SendGrid | Per email | ~$20/month |
| Stripe | 2.9% + $0.30/txn | Pass-through to users |

**Total infrastructure:** ~$500-700/month at MVP scale

---

## Next Steps

1. **Project Setup:** Initialize monorepo with Node.js services + Vue frontend
2. **Family Service:** User registration, family creation, invites
3. **Request Service:** Basic request creation and status
4. **Stripe Integration:** Connect onboarding, payment flow
5. **Notification Service:** SMS + email delivery
6. **Voice Integration:** Siri Shortcuts + Google Assistant

---

*Architecture document complete. Ready for implementation.*

