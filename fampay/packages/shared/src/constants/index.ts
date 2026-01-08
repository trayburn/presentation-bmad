/**
 * Shared constants for FamPay
 */

export const PUBSUB_TOPICS = {
  // Request events
  REQUEST_CREATED: 'request-created',
  REQUEST_UPDATED: 'request-updated',
  REQUEST_EXPIRED: 'request-expired',

  // Approval events
  APPROVAL_APPROVED: 'approval-approved',
  APPROVAL_DECLINED: 'approval-declined',
  APPROVAL_COUNTERED: 'approval-countered',

  // Payment events
  PAYMENT_INITIATED: 'payment-initiated',
  PAYMENT_COMPLETED: 'payment-completed',
  PAYMENT_FAILED: 'payment-failed',

  // Notification events
  NOTIFICATION_SENT: 'notification-sent',
  NOTIFICATION_DELIVERED: 'notification-delivered',

  // User/Family events
  USER_CREATED: 'user-created',
  FAMILY_CREATED: 'family-created',
  MEMBER_INVITED: 'member-invited',
  MEMBER_JOINED: 'member-joined',
} as const;

export const HTTP_STATUS = {
  OK: 200,
  CREATED: 201,
  NO_CONTENT: 204,
  BAD_REQUEST: 400,
  UNAUTHORIZED: 401,
  FORBIDDEN: 403,
  NOT_FOUND: 404,
  CONFLICT: 409,
  UNPROCESSABLE_ENTITY: 422,
  INTERNAL_SERVER_ERROR: 500,
} as const;

export const CURRENCY = {
  USD: 'USD',
} as const;

export const MAGIC_LINK_EXPIRY_MINUTES = 15;
export const SESSION_EXPIRY_HOURS = 24;
export const PASSWORD_MIN_LENGTH = 8;
export const PIN_LENGTH = 4;
