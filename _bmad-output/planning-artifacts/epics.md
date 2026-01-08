---
stepsCompleted: [1, 2, 3, 4]
status: complete
inputDocuments:
  - '_bmad-output/planning-artifacts/prd-fampay-2026-01-07.md'
  - '_bmad-output/planning-artifacts/architecture-fampay-2026-01-07.md'
workflowType: 'epics-and-stories'
project_name: 'FamPay'
user_name: 'Tim'
date: '2026-01-07'
---

# FamPay - Epic Breakdown

## Overview

This document provides the complete epic and story breakdown for FamPay, decomposing the requirements from the PRD and Architecture into implementable stories.

## Requirements Inventory

### Functional Requirements

FR1: Voice Requests - Users can request money via voice commands ("Hey Siri, ask Mom for $50") through Siri Shortcuts and Google Assistant integration
FR2: SMS Approval - Approvers receive one-tap PIN-secured approval via SMS link for pending requests
FR3: Email Workflow - Full approval flow via email for grandparents and users preferring email channel
FR4: Instant Liquidity - Funds are spendable immediately upon receipt (<30 seconds from approval)
FR5: Confirmation Chain - Complete notification chain: Sent → Received → Acknowledged for all transactions
FR6: Rich Requests - Optional description and photo/video attachment capability for money requests
FR7: Negotiation - Counter-offer capability allowing approvers to send a different amount than requested
FR8: Family Trust Model - Invite-based family membership with instant elevated trust, no surveillance
FR9: Transaction History - Full audit trail with proof of all transactions
FR10: Accessibility - Large fonts, system font preferences honored, WCAG 2.1 AA compliance

### NonFunctional Requirements

NFR1: Performance - Less than 30 seconds from approval to spendable funds
NFR2: Security - PIN-secured approvals, no stored payment credentials on device
NFR3: Privacy - Zero transaction surveillance, no data selling, minimal data retention
NFR4: Accessibility - WCAG 2.1 AA compliance, large font support
NFR5: Availability - 99.9% uptime for core transfer functionality

### Additional Requirements

**From Architecture:**

- AR1: Stripe Connect Integration - Partner with Stripe Connect for payment processing, Connect accounts for each user, instant payouts to debit cards
- AR2: Event-Driven Microservices - 5 services (Request, Approval, Payment, Notification, Family) communicating via GCP Pub/Sub
- AR3: Multi-Channel Notification Routing - Route notifications to user's preferred channel (SMS/Twilio, Email/SendGrid, Push/FCM)
- AR4: Magic Link Authentication - Time-limited magic links for SMS/email approval flows with PIN verification
- AR5: Database Per Service - Each service owns its data (PostgreSQL), no cross-service database access
- AR6: JWT Authentication - App/Web authentication via Firebase Auth or Auth0
- AR7: API Gateway - GCP API Gateway for rate limiting, auth, and routing
- AR8: Infrastructure Setup - Cloud Run containers, Terraform IaC, CI/CD via Cloud Build
- AR9: Observability - Cloud Monitoring, Cloud Logging, Cloud Trace for metrics, logs, and distributed tracing

**Starter Template Note:** Architecture specifies Node.js (TypeScript) + Vue 3 + GCP PaaS stack with monorepo structure.

### FR Coverage Map

| FR | Epic | Description |
|----|------|-------------|
| FR1 | Epic 5 | Voice Requests via Siri/Google Assistant |
| FR2 | Epic 3 | SMS Approval flow |
| FR3 | Epic 4 | Email Workflow for grandparents |
| FR4 | Epic 2 | Instant Liquidity (<30s) |
| FR5 | Epic 6 | Confirmation Chain |
| FR6 | Epic 7 | Rich Requests (attachments) |
| FR7 | Epic 7 | Negotiation / Counter-offers |
| FR8 | Epic 1 | Family Trust Model |
| FR9 | Epic 2 | Transaction History |
| FR10 | Epic 1 & 4 | Accessibility |

## Epic List

### Epic 1: Family Foundation & User Onboarding
Users can register, create families, invite members, and establish trust relationships. Payment capability is set up via Stripe Connect.
**FRs covered:** FR8, FR10

### Epic 2: Core Money Requests & Approvals
Users can request money from family members and approve/decline requests via the mobile app with instant liquidity.
**FRs covered:** FR4, FR9

### Epic 3: SMS Approval Channel
Parents can approve requests via SMS without opening the app using magic links and PIN verification.
**FRs covered:** FR2

### Epic 4: Email Workflow Channel
Grandparents can send money and approve requests entirely via email with large-font, accessible interfaces.
**FRs covered:** FR3, FR10

### Epic 5: Voice Request Integration
Users can initiate money requests via voice assistants (Siri Shortcuts, Google Assistant).
**FRs covered:** FR1

### Epic 6: Confirmation Chain & Acknowledgments
Complete visibility into transaction status with thank-you acknowledgments (Sent→Received→Acknowledged).
**FRs covered:** FR5

### Epic 7: Rich Requests & Negotiation
Enhanced request capabilities with photo/video attachments and counter-offer negotiation.
**FRs covered:** FR6, FR7

---

## Epic 1: Family Foundation & User Onboarding

Users can register, create families, invite members, and establish trust relationships. Payment capability is set up via Stripe Connect.

### Story 1.1: Project Scaffolding & Infrastructure

As a **development team**,
I want **the project infrastructure and monorepo structure set up**,
So that **all services can be developed and deployed consistently**.

**Acceptance Criteria:**

**Given** a new project needs to be initialized
**When** the scaffolding is complete
**Then** a monorepo structure exists with folders for: api-gateway, services (family, request, approval, payment, notification), and frontend (web, mobile)
**And** Node.js/TypeScript is configured with shared ESLint, Prettier, and tsconfig
**And** Docker configurations exist for local development
**And** GCP API Gateway configuration is templated
**And** CI/CD pipeline (Cloud Build) is configured for the monorepo
**And** Terraform base configuration exists for GCP resources
**And** Environment configuration (.env.example) documents all required variables

---

### Story 1.2: User Registration

As a **new user**,
I want **to create an account with my email and password**,
So that **I can access FamPay and manage family payments**.

**Acceptance Criteria:**

**Given** I am on the registration page
**When** I enter a valid email, password (min 8 chars, 1 uppercase, 1 number), and display name
**Then** my account is created in the family_db users table
**And** a JWT token is returned for immediate login
**And** I receive a welcome email via SendGrid
**And** my account is marked as email_verified=false until I click the verification link

**Given** I try to register with an email that already exists
**When** I submit the registration form
**Then** I see an error "An account with this email already exists"
**And** no duplicate account is created

**Given** I am a user with accessibility needs
**When** I view the registration form
**Then** all form fields have proper labels and ARIA attributes
**And** the form respects system font size preferences
**And** color contrast meets WCAG 2.1 AA standards

---

### Story 1.3: User Authentication (Login/Logout)

As a **registered user**,
I want **to log in and out of my account securely**,
So that **I can access my family payments and keep my account secure**.

**Acceptance Criteria:**

**Given** I am a registered user on the login page
**When** I enter my correct email and password
**Then** I am authenticated and receive a JWT token
**And** my session is stored in Redis with a 24-hour expiry
**And** I am redirected to my dashboard

**Given** I enter incorrect credentials
**When** I submit the login form
**Then** I see a generic error "Invalid email or password"
**And** no specific information about which field was wrong is revealed
**And** failed attempt is logged for security monitoring

**Given** I am logged in
**When** I click logout
**Then** my session is invalidated in Redis
**And** my JWT token is added to a blocklist
**And** I am redirected to the login page

**Given** I have forgotten my password
**When** I click "Forgot Password" and enter my email
**Then** a password reset link is sent to my email (valid for 1 hour)
**And** I can set a new password via the reset link

---

### Story 1.4: User Profile Management

As a **registered user**,
I want **to view and update my profile and notification preferences**,
So that **I can control how FamPay communicates with me**.

**Acceptance Criteria:**

**Given** I am logged in
**When** I navigate to my profile page
**Then** I see my display name, email, and phone number (if set)
**And** I see my notification channel preference (SMS, Email, or Push)

**Given** I am on my profile page
**When** I update my display name or phone number
**Then** my profile is updated in family_db
**And** I see a confirmation message

**Given** I want to change my notification preference
**When** I select a different channel (SMS, Email, Push)
**Then** my preference is saved
**And** future notifications use my new preferred channel

**Given** I am a grandparent user (age 65+)
**When** I view my profile
**Then** I see a "Large Text Mode" toggle
**And** enabling it increases base font size by 25%

---

### Story 1.5: Family Creation

As a **registered user**,
I want **to create a new family group**,
So that **I can invite my family members and start sending money**.

**Acceptance Criteria:**

**Given** I am logged in and have no family
**When** I click "Create Family"
**Then** I can enter a family name (e.g., "The Johnsons")
**And** the family is created in family_db families table
**And** I am automatically added as a member with role="owner"
**And** the membership record is created in family_db memberships table

**Given** I already belong to a family
**When** I try to create another family
**Then** I see information that I already belong to a family
**And** I have the option to leave my current family first

**Given** I am a family owner
**When** I view my family dashboard
**Then** I see the family name, member count, and my role
**And** I see options to invite members and manage settings

---

### Story 1.6: Family Member Invitation

As a **family owner**,
I want **to invite family members via email or SMS**,
So that **they can join my family and participate in payments**.

**Acceptance Criteria:**

**Given** I am a family owner
**When** I click "Invite Member" and enter an email address
**Then** an invitation email is sent via SendGrid
**And** the invitation contains a unique, time-limited invite link (7 days)
**And** a pending_invitation record is created in family_db

**Given** I am a family owner
**When** I click "Invite Member" and enter a phone number
**Then** an invitation SMS is sent via Twilio
**And** the SMS contains a short invite link

**Given** I try to invite someone who is already a family member
**When** I submit the invitation
**Then** I see a message "This person is already in your family"
**And** no duplicate invitation is sent

**Given** an invitation has expired (>7 days)
**When** the invitee clicks the link
**Then** they see "This invitation has expired"
**And** they are prompted to request a new invitation

---

### Story 1.7: Accept Family Invitation

As an **invited user**,
I want **to accept a family invitation and join the family**,
So that **I can send and receive money from family members**.

**Acceptance Criteria:**

**Given** I received a family invitation and I'm not registered
**When** I click the invite link
**Then** I am taken to a registration page with the family context preserved
**And** after registration, I am automatically added to the family
**And** my trust_level is set to "family" (elevated trust per FR8)

**Given** I received a family invitation and I'm already registered
**When** I click the invite link and log in
**Then** I am added to the family with trust_level="family"
**And** the pending_invitation is marked as accepted
**And** I see a welcome message with the family name

**Given** I am added to a family
**When** my membership is created
**Then** existing family members receive a notification "[Name] joined the family!"
**And** I appear in the family member list immediately

---

### Story 1.8: Stripe Connect Onboarding

As a **family member**,
I want **to connect my bank account via Stripe**,
So that **I can receive instant payouts when family members send me money**.

**Acceptance Criteria:**

**Given** I am a registered user without Stripe Connect
**When** I navigate to "Payment Setup" 
**Then** I see an explanation of why Stripe Connect is needed
**And** I see a "Connect Bank Account" button

**Given** I click "Connect Bank Account"
**When** the Stripe Connect OAuth flow initiates
**Then** I am redirected to Stripe's hosted onboarding
**And** I can enter my bank details securely on Stripe's domain

**Given** I complete Stripe onboarding successfully
**When** Stripe redirects back to FamPay
**Then** my stripe_connect_account_id is stored in payments_db stripe_accounts
**And** my account shows "Payment Setup Complete ✓"
**And** instant_payouts_enabled is set based on Stripe's verification

**Given** I have not completed Stripe onboarding
**When** someone tries to send me money
**Then** the payment is held in escrow
**And** I receive a notification "Complete payment setup to receive $X from [sender]"

---

## Epic 2: Core Money Requests & Approvals

Users can request money from family members and approve/decline requests via the mobile app with instant liquidity.

### Story 2.1: Create Money Request (App)

As a **family member**,
I want **to request money from another family member via the app**,
So that **I can easily ask for funds when I need them**.

**Acceptance Criteria:**

**Given** I am logged in and belong to a family
**When** I tap "Request Money"
**Then** I see a list of my family members to request from
**And** I can enter an amount (min $1, max $2,500 per request)
**And** I can optionally add a description (e.g., "for gas")

**Given** I submit a valid money request
**When** the request is created
**Then** a request record is created in requests_db with status="pending"
**And** a `request.created` event is published to Pub/Sub
**And** I see confirmation "Request sent to [name]!"

**Given** the recipient has notification preferences set
**When** my request is created
**Then** Notification Service receives the `request.created` event
**And** the recipient is notified via their preferred channel

---

### Story 2.2: View Pending Requests

As a **family member**,
I want **to see all pending money requests (sent and received)**,
So that **I can track what I've asked for and what others need from me**.

**Acceptance Criteria:**

**Given** I am logged in
**When** I navigate to "Requests"
**Then** I see two tabs: "Sent" and "Received"

**Given** I view "Sent" requests
**When** I have pending outgoing requests
**Then** I see each request with: recipient name, amount, description, date, status
**And** I can tap to view details or cancel the request

**Given** I view "Received" requests
**When** I have pending incoming requests
**Then** I see each request with: sender name, amount, description, date
**And** I see "Approve" and "Decline" action buttons

---

### Story 2.3: Approve Money Request (App)

As a **family member with a pending request**,
I want **to approve the request with my PIN**,
So that **money is sent instantly to the requester**.

**Acceptance Criteria:**

**Given** I have a pending request in my "Received" list
**When** I tap "Approve"
**Then** I am prompted to enter my 4-digit PIN

**Given** I enter the correct PIN
**When** I confirm approval
**Then** the request status changes to "approved" in requests_db
**And** an `approval.approved` event is published to Pub/Sub
**And** Payment Service initiates the Stripe transfer
**And** I see confirmation "Sent $X to [name]!"

**Given** the Stripe transfer completes successfully
**When** Payment Service processes the transfer
**Then** a `payment.completed` event is published
**And** funds are available to the recipient in <30 seconds (FR4)
**And** the request status changes to "completed"

**Given** I enter an incorrect PIN 3 times
**When** I fail the third attempt
**Then** my approval ability is locked for 15 minutes
**And** I receive a security notification

---

### Story 2.4: Decline Money Request

As a **family member with a pending request**,
I want **to decline a request I don't want to fulfill**,
So that **the requester knows I can't send money right now**.

**Acceptance Criteria:**

**Given** I have a pending request in my "Received" list
**When** I tap "Decline"
**Then** I can optionally add a reason (e.g., "Maybe next week")

**Given** I confirm the decline
**When** the action is processed
**Then** the request status changes to "declined" in requests_db
**And** an `approval.declined` event is published
**And** the requester is notified "[Name] declined your request"
**And** if I added a reason, it's included in the notification

---

### Story 2.5: Transaction History

As a **family member**,
I want **to see my complete transaction history**,
So that **I have an audit trail of all money sent and received (FR9)**.

**Acceptance Criteria:**

**Given** I am logged in
**When** I navigate to "History"
**Then** I see a chronological list of all my transactions

**Given** I view a transaction
**When** I look at the details
**Then** I see: date/time, amount, sender/recipient, description, status
**And** I see the confirmation chain status (Sent/Received/Acknowledged)

**Given** I want to filter transactions
**When** I use the filter options
**Then** I can filter by: date range, sent/received, family member

**Given** I need proof of a transaction
**When** I tap "Get Receipt"
**Then** I receive a formatted receipt via email
**And** the receipt includes transaction ID, timestamp, and both party names

---

### Story 2.6: PIN Setup and Management

As a **family member**,
I want **to set up and manage my security PIN**,
So that **my approvals are protected (FR-NFR2)**.

**Acceptance Criteria:**

**Given** I am a new user who hasn't set a PIN
**When** I try to approve my first request
**Then** I am prompted to create a 4-digit PIN
**And** I must confirm the PIN by entering it twice

**Given** I want to change my PIN
**When** I go to Security Settings
**Then** I must enter my current PIN first
**And** then I can set a new PIN

**Given** I've forgotten my PIN
**When** I tap "Forgot PIN"
**Then** I must verify via email (magic link)
**And** after verification, I can set a new PIN
**And** a security alert is sent to my email

---

## Epic 3: SMS Approval Channel

Parents can approve requests via SMS without opening the app using magic links and PIN verification.

### Story 3.1: SMS Notification for New Requests

As a **family member with SMS preference**,
I want **to receive request notifications via SMS**,
So that **I can see and act on requests without opening the app**.

**Acceptance Criteria:**

**Given** my notification preference is set to "SMS"
**When** a family member sends me a money request
**Then** I receive an SMS via Twilio within 30 seconds

**Given** I receive the SMS
**When** I read it
**Then** I see: requester name, amount, description (if provided)
**And** I see a short link to approve/decline
**And** the message is under 160 characters for single SMS delivery

Example: "Kyle requested $50 for gas. Tap to respond: [short-link]"

---

### Story 3.2: Magic Link Approval Page

As a **family member**,
I want **to tap the SMS link and see a simple approval interface**,
So that **I can approve quickly without downloading the app**.

**Acceptance Criteria:**

**Given** I tap the approval link in my SMS
**When** the page loads
**Then** I see the request details: requester, amount, description
**And** I see large "Approve" and "Decline" buttons
**And** the page is mobile-optimized and accessible

**Given** the magic link token
**When** Approval Service validates it
**Then** the token must be <24 hours old
**And** the token must not have been used before
**And** invalid tokens show "This link has expired"

**Given** I am on the approval page
**When** I tap "Approve"
**Then** I am prompted to enter my PIN
**And** the PIN entry uses large number buttons (accessibility)

---

### Story 3.3: SMS PIN Verification and Approval

As a **family member approving via SMS link**,
I want **to enter my PIN to confirm the approval**,
So that **the transfer is secure and funds are sent instantly**.

**Acceptance Criteria:**

**Given** I tapped "Approve" on the magic link page
**When** I enter my correct 4-digit PIN
**Then** the approval is processed via Approval Service
**And** an `approval.approved` event is published
**And** I see "✓ Sent $X to [name]!" confirmation
**And** funds are available to recipient in <30 seconds

**Given** I enter wrong PIN
**When** I fail 3 times
**Then** the magic link is invalidated
**And** I must request a new approval link via the app
**And** a security alert is sent to my email

**Given** I tap "Decline" instead
**When** I confirm the decline
**Then** no PIN is required for decline
**And** the requester is notified of the decline

---

### Story 3.4: SMS Delivery Tracking

As a **system operator**,
I want **SMS delivery to be tracked and fallback to work**,
So that **users always receive their notifications**.

**Acceptance Criteria:**

**Given** an SMS is sent via Twilio
**When** Twilio provides delivery status
**Then** the status is recorded in notifications_db (queued, sent, delivered, failed)

**Given** SMS delivery fails
**When** the failure is detected
**Then** retry up to 2 times with exponential backoff
**And** if still failing, fallback to push notification
**And** if push fails, fallback to email

**Given** I need to audit notifications
**When** I view notification logs
**Then** I see delivery attempts, timestamps, and final status

---

## Epic 4: Email Workflow Channel

Grandparents can send money and approve requests entirely via email with large-font, accessible interfaces.

### Story 4.1: Email Notification for Requests

As a **family member with email preference**,
I want **to receive request notifications via email**,
So that **I can review and act on requests from my inbox**.

**Acceptance Criteria:**

**Given** my notification preference is set to "Email"
**When** a family member sends me a money request
**Then** I receive an email via SendGrid within 2 minutes

**Given** I receive the email
**When** I open it
**Then** I see a large, clear layout with requester name and photo (if available)
**And** I see the amount in large font (24px+)
**And** I see description and request date
**And** I see prominent "Approve" and "Decline" buttons
**And** the email works without images (text fallback per Architecture)

---

### Story 4.2: Email Approval Web Interface

As a **grandparent user**,
I want **to click the email button and see a simple, large-text interface**,
So that **I can approve requests easily without struggling to read**.

**Acceptance Criteria:**

**Given** I click "Approve" in the email
**When** the approval page loads
**Then** the page uses minimum 18px base font size
**And** buttons are large (min 48px touch targets)
**And** high contrast colors are used (WCAG AA)
**And** the layout is single-column for simplicity

**Given** I am Ruth (grandparent persona, age 65+)
**When** I view the approval page
**Then** I see only essential information (no clutter)
**And** the PIN entry has large, spaced number buttons
**And** confirmation messages use simple, clear language

---

### Story 4.3: Proactive Send Money (Birthday Reminders)

As a **grandparent**,
I want **to receive birthday reminders and easily send money**,
So that **I never miss my grandchildren's special days**.

**Acceptance Criteria:**

**Given** a family member's birthday is tomorrow
**When** the daily scheduler runs
**Then** grandparent family members receive an email reminder
**And** the email says "Kyle's birthday is tomorrow! 🎂"
**And** a "Send Birthday Gift" button is prominently displayed

**Given** I click "Send Birthday Gift"
**When** the send money page loads
**Then** the recipient is pre-filled (Kyle)
**And** amount is pre-filled with $50 (configurable default)
**And** the occasion is pre-filled as "Birthday Gift"
**And** I only need to confirm with my PIN

**Given** I confirm the birthday gift
**When** the payment processes
**Then** a special birthday-themed notification is sent to the recipient
**And** the request is created as pre-approved (skips approval step)

---

### Story 4.4: Email-Only Send Money Flow

As a **grandparent**,
I want **to send money to family members entirely via email**,
So that **I don't need to use an app or website**.

**Acceptance Criteria:**

**Given** I am a grandparent with email preference
**When** I receive the weekly family digest email
**Then** I see a "Send Money" button for each family member

**Given** I click "Send Money to Kyle"
**When** the send page loads
**Then** I see a large-font form with amount input
**And** I can add an optional message
**And** pre-set amount buttons ($20, $50, $100) are available

**Given** I enter an amount and my PIN
**When** I click "Send"
**Then** the money is sent immediately (pre-approved flow)
**And** I see large-text confirmation "✓ You sent $50 to Kyle!"
**And** Kyle is notified of the gift

---

## Epic 5: Voice Request Integration

Users can initiate money requests via voice assistants (Siri Shortcuts, Google Assistant).

### Story 5.1: Siri Shortcut Integration

As a **teen user with an iPhone**,
I want **to request money using Siri**,
So that **I can ask for money hands-free**.

**Acceptance Criteria:**

**Given** I have the FamPay app installed
**When** I set up Siri Shortcuts in the app
**Then** I can create shortcuts like "Ask Mom for money"
**And** the shortcut is configured with: recipient, optional default amount

**Given** I say "Hey Siri, ask Mom for $50"
**When** Siri processes the shortcut
**Then** Siri confirms "Asking Mom for $50. What's it for?"
**And** I can say "for gas" or "skip"
**And** the request is created via the Request Service API

**Given** the voice request is created
**When** Request Service processes it
**Then** a `request.created` event is published
**And** Mom is notified via her preferred channel
**And** Siri confirms "Done. I've asked Mom for $50 for gas."

---

### Story 5.2: Google Assistant Integration

As a **teen user with an Android phone**,
I want **to request money using Google Assistant**,
So that **I can ask for money hands-free**.

**Acceptance Criteria:**

**Given** I have linked FamPay to Google Assistant
**When** I say "Hey Google, ask Dad for $30"
**Then** Google Assistant invokes the FamPay action
**And** prompts "What is this for?" (optional)
**And** creates the request via Request Service

**Given** the integration is set up
**When** I use conversational requests
**Then** phrases like "Ask Mom for gas money" work
**And** "Request $50 from Dad for groceries" works
**And** the assistant handles amount and recipient extraction

**Given** an error occurs (e.g., recipient not found)
**When** Google Assistant handles it
**Then** I hear "I couldn't find that family member. Try again?"
**And** the error is logged for debugging

---

### Story 5.3: Voice Request with Attachment

As a **teen user**,
I want **to add context to my voice request**,
So that **my parent understands why I need the money**.

**Acceptance Criteria:**

**Given** I created a request via voice
**When** the request is pending
**Then** I can open the app to add a photo attachment
**And** the request shows "Add photo for context?"

**Given** I add a photo (e.g., gas gauge showing empty)
**When** the photo is uploaded
**Then** it's stored and linked to the request in requests_db
**And** the recipient's notification is updated to include the photo
**And** a `request.updated` event is published

---

## Epic 6: Confirmation Chain & Acknowledgments

Complete visibility into transaction status with thank-you acknowledgments (Sent→Received→Acknowledged).

### Story 6.1: Transaction Status Tracking

As a **family member**,
I want **to see the complete status chain of my transactions**,
So that **I know money was received and acknowledged**.

**Acceptance Criteria:**

**Given** I sent money to a family member
**When** I view the transaction
**Then** I see a status chain: Sent → Received → Acknowledged
**And** each status shows timestamp when it occurred
**And** incomplete statuses show as pending

**Given** money was just sent
**When** the recipient's balance updates
**Then** status automatically changes to "Received"
**And** sender is notified "Kyle received your $50"
**And** timestamp is recorded

---

### Story 6.2: Thank You Acknowledgment

As a **money recipient**,
I want **to send a thank-you to the sender**,
So that **they know I appreciate the money**.

**Acceptance Criteria:**

**Given** I received money from a family member
**When** I view the notification
**Then** I see a "Thank [Name]" button prominently displayed

**Given** I tap "Thank Mom"
**When** the acknowledgment is sent
**Then** the transaction status updates to "Acknowledged"
**And** Mom receives a notification "Kyle thanked you! 🙏"
**And** the confirmation chain shows complete: ✓ Sent → ✓ Received → ✓ Acknowledged

**Given** I want to add a personal message
**When** I tap "Thank with message"
**Then** I can type a short message (140 chars max)
**And** the message is included in the notification

---

### Story 6.3: Confirmation Chain Notifications

As a **money sender**,
I want **to receive notifications at each step of the chain**,
So that **I have complete visibility and peace of mind**.

**Acceptance Criteria:**

**Given** I sent money
**When** each status change occurs
**Then** I receive a notification via my preferred channel:
  - "✓ $50 sent to Kyle" (Sent)
  - "✓ Kyle received your $50" (Received)  
  - "✓ Kyle thanked you!" (Acknowledged)

**Given** acknowledgment hasn't happened in 24 hours
**When** the system checks
**Then** a gentle reminder is sent to recipient: "Don't forget to thank Mom for the $50!"
**And** this is optional and can be disabled in settings

---

### Story 6.4: Confirmation Chain Dashboard

As a **parent**,
I want **to see confirmation rates across all my transactions**,
So that **I can see which kids acknowledge gifts**.

**Acceptance Criteria:**

**Given** I am logged in as a parent
**When** I view the family dashboard
**Then** I see confirmation chain metrics:
  - "95% of transactions fully confirmed this month"
  - Per-child acknowledgment rates

**Given** I have multiple children
**When** I view individual stats
**Then** I see acknowledgment rate per child
**And** average time to acknowledge

---

## Epic 7: Rich Requests & Negotiation

Enhanced request capabilities with photo/video attachments and counter-offer negotiation.

### Story 7.1: Photo Attachment on Requests

As a **requester**,
I want **to attach a photo to my request**,
So that **the approver has context for why I need money**.

**Acceptance Criteria:**

**Given** I am creating a money request
**When** I tap "Add Photo"
**Then** I can take a new photo or select from gallery
**And** the photo is uploaded to cloud storage
**And** a thumbnail is shown on the request

**Given** my request has a photo
**When** the approver views it
**Then** they see the photo in the request details
**And** they can tap to view full size
**And** photos are included in SMS (as MMS) and email notifications

**Given** I want to remove a photo
**When** I tap the X on the thumbnail before sending
**Then** the photo is removed
**And** storage is cleaned up

---

### Story 7.2: Video Attachment on Requests

As a **requester**,
I want **to attach a short video to my request**,
So that **I can explain the situation more personally**.

**Acceptance Criteria:**

**Given** I am creating a money request
**When** I tap "Add Video"
**Then** I can record a video (max 30 seconds)
**Or** I can select an existing video from gallery

**Given** I record/select a video
**When** it's attached
**Then** the video is compressed and uploaded
**And** a thumbnail preview is shown
**And** video is hosted on cloud storage with signed URLs

**Given** the approver views the request
**When** they see the video attachment
**Then** they can play it inline
**And** email recipients see a "Watch Video" link

---

### Story 7.3: Counter-Offer Flow

As an **approver**,
I want **to send a different amount than requested**,
So that **I can negotiate without fully declining**.

**Acceptance Criteria:**

**Given** I have a pending request for $50
**When** I tap "Counter-Offer" (instead of Approve/Decline)
**Then** I see an amount input pre-filled with $50
**And** I can change it to a different amount (e.g., $30)
**And** I can add an optional message ("$30 is all I can do right now")

**Given** I submit a counter-offer
**When** it's processed
**Then** an `approval.countered` event is published
**And** the original request status changes to "countered"
**And** the requester is notified "Mom offered $30 instead of $50"

---

### Story 7.4: Accept or Decline Counter-Offer

As a **requester**,
I want **to respond to a counter-offer**,
So that **I can accept the lower amount or decline it**.

**Acceptance Criteria:**

**Given** I received a counter-offer
**When** I view the notification
**Then** I see the original amount ($50) and offered amount ($30)
**And** I see the approver's message if provided
**And** I see "Accept $30" and "Decline" buttons

**Given** I tap "Accept $30"
**When** the acceptance is processed
**Then** the counter-offer becomes an approved transfer
**And** $30 is sent via Stripe (not $50)
**And** both parties are notified of the completed transfer

**Given** I tap "Decline"
**When** the decline is processed
**Then** the request is closed with status "counter_declined"
**And** both parties are notified
**And** I can create a new request if desired

