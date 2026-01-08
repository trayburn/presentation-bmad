---
status: stub
date: 2026-01-07
author: Tim
project_name: FamPay
source: product-brief-presentation-bmad-2026-01-07.md
---

# Product Requirements Document: FamPay

## 1. Overview

**Product Name:** FamPay  
**Vision:** Privacy-first P2P payment platform for families  
**Business Model:** Transaction fees (no data harvesting)

## 2. Problem Statement

Family money transfers are broken: arbitrary limits, multi-day delays, no confirmation chain, and hidden surveillance. Existing solutions (Zelle, Venmo, CashApp) monetize user data rather than serving family needs.

## 3. Target Users

| Persona | Age | Primary Need | Channel Preference |
|---------|-----|--------------|-------------------|
| Busy Parent (Sarah) | 35-55 | Audit trail + certainty | SMS approval |
| Teen Requester (Kyle) | 16-22 | Voice requests + autonomy | Voice + App |
| Grandparent (Ruth) | 65+ | Email workflow + protective friction | Email |

## 4. Functional Requirements

### 4.1 Core Features (MVP)

| ID | Feature | Description | Priority |
|----|---------|-------------|----------|
| F1 | Voice Requests | "Hey Siri, ask Mom for $50" via Siri/Google Assistant | P0 |
| F2 | SMS Approval | One-tap PIN-secured approval via SMS link | P0 |
| F3 | Email Workflow | Full approval flow via email for grandparents | P0 |
| F4 | Instant Liquidity | Funds spendable immediately upon receipt | P0 |
| F5 | Confirmation Chain | Sent → Received → Acknowledged notifications | P0 |
| F6 | Rich Requests | Optional description + photo/video attachment | P1 |
| F7 | Negotiation | Counter-offer / send different amount | P1 |
| F8 | Family Trust Model | Invite = instant elevated trust, no surveillance | P0 |
| F9 | Transaction History | Full audit trail with proof | P0 |
| F10 | Accessibility | Large fonts, system font preferences honored | P0 |

### 4.2 Out of Scope (MVP)

- Merchant payments
- Social feed / public transactions
- Spending surveillance
- Accountless receiving
- Bank balance integration
- Recurring sends
- Family Pool collective gifting

## 5. Non-Functional Requirements

| Category | Requirement |
|----------|-------------|
| Performance | < 30 seconds from approval to spendable funds |
| Security | PIN-secured approvals, no stored payment credentials on device |
| Privacy | Zero transaction surveillance, no data selling, minimal data retention |
| Accessibility | WCAG 2.1 AA compliance, large font support |
| Availability | 99.9% uptime for core transfer functionality |

## 6. User Journeys

### 6.1 Teen Requests Money from Parent
1. Teen: "Hey Siri, ask Mom for $50 for gas"
2. System: Creates request with optional photo attachment
3. Parent: Receives SMS with one-tap approval link
4. Parent: Taps link → enters PIN → approves (or counter-offers)
5. Teen: Receives instant notification + spendable funds
6. Teen: Optional thank-you tap sends acknowledgment to parent

### 6.2 Grandparent Sends Birthday Money
1. Grandparent: Opens email notification "Kyle's birthday is tomorrow"
2. Grandparent: Clicks "Send Birthday Gift" button
3. System: Shows large-font interface with pre-filled $50
4. Grandparent: Confirms with PIN
5. Grandchild: Receives funds + sends thank-you
6. Grandparent: Receives thank-you notification

## 7. Success Metrics

| Metric | Target |
|--------|--------|
| Confirmation Rate | 95%+ full chain (Sent→Received→Acknowledged) |
| Time to Spendable | < 30 seconds |
| Family Activation | 60% invite 2+ members |
| Cross-Gen Usage | 40% families have grandparent user |
| Monthly Active | 70% retention |

## 8. Technical Constraints

- Must integrate with iOS Siri Shortcuts and Google Assistant
- SMS delivery via reliable provider (Twilio or equivalent)
- Email must work without images (text-based approval option)
- Must support offline PIN entry (queue approval when online)

## 9. Risks & Mitigations

| Risk | Impact | Mitigation |
|------|--------|------------|
| Voice assistant API changes | High | Abstract voice layer, support multiple providers |
| SMS delivery failures | High | Fallback to push notification + email |
| Regulatory compliance (money transmission) | Critical | Partner with licensed payment processor |
| Grandparent adoption friction | Medium | Dedicated onboarding flow, phone support option |

---

*This is a stub PRD generated from the Product Brief for architecture planning purposes.*
