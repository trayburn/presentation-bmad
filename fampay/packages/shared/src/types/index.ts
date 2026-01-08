/**
 * Shared type definitions for FamPay
 */

export interface User {
  id: string;
  email: string;
  displayName: string;
  phone?: string;
  emailVerified: boolean;
  createdAt: Date;
  updatedAt: Date;
}

export interface Family {
  id: string;
  name: string;
  createdBy: string;
  createdAt: Date;
  updatedAt: Date;
}

export interface FamilyMember {
  id: string;
  familyId: string;
  userId: string;
  role: 'admin' | 'member';
  joinedAt: Date;
}

export interface MoneyRequest {
  id: string;
  requesterId: string;
  approverId: string;
  amount: number;
  currency: string;
  description?: string;
  status: RequestStatus;
  createdAt: Date;
  updatedAt: Date;
}

export type RequestStatus = 'pending' | 'approved' | 'declined' | 'expired' | 'completed';

export interface Approval {
  id: string;
  requestId: string;
  approverId: string;
  status: 'pending' | 'approved' | 'declined' | 'countered';
  counterAmount?: number;
  approvedAt?: Date;
  pin?: string;
}

export interface Payment {
  id: string;
  requestId: string;
  stripeTransferId?: string;
  amount: number;
  currency: string;
  status: 'initiated' | 'processing' | 'completed' | 'failed';
  completedAt?: Date;
}

export interface Notification {
  id: string;
  userId: string;
  type: NotificationType;
  channel: NotificationChannel;
  title: string;
  body: string;
  status: 'pending' | 'sent' | 'delivered' | 'read' | 'failed';
  sentAt?: Date;
  deliveredAt?: Date;
  readAt?: Date;
}

export type NotificationType = 
  | 'request_received'
  | 'request_approved'
  | 'request_declined'
  | 'payment_completed'
  | 'thank_you';

export type NotificationChannel = 'sms' | 'email' | 'push';

export interface UserPreferences {
  userId: string;
  preferredChannel: NotificationChannel;
  smsEnabled: boolean;
  emailEnabled: boolean;
  pushEnabled: boolean;
}
