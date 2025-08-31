# Location-based Social ChatApp Fullstack Architecture Document

**Project Name:** Location-based Social ChatApp  
**Date:** 2024-12-19  
**Version:** 1.0  
**Status:** Draft

---

## Introduction

Tài liệu này định nghĩa kiến trúc full-stack hoàn chỉnh cho **Location-based Social ChatApp**, bao gồm backend systems, frontend implementation, và integration giữa chúng. Nó phục vụ như single source of truth cho AI-driven development, đảm bảo consistency across toàn bộ technology stack.

### Starter Template or Existing Project

**N/A - Greenfield project**

Dự án được xây dựng từ đầu với technical foundation đã được định nghĩa:
- **Frontend:** React.js với TypeScript
- **Backend:** Node.js với Express và Socket.io
- **Map:** Mapbox GL JS
- **Database:** MongoDB cho user data, Redis cho real-time caching
- **Architecture:** Monorepo structure với shared components

### Change Log

| Date | Version | Description | Author |
|------|---------|-------------|--------|
| 2024-12-19 | 1.0 | Initial architecture creation | Architect |

---

## High Level Architecture

### Technical Summary

Location-based Social ChatApp sử dụng **modern full-stack architecture** với React.js frontend và Node.js backend, được deploy trên **Vercel platform** với Supabase cho database và real-time features. Kiến trúc tập trung vào **real-time communication** thông qua WebSocket connections, **privacy-first design** với granular controls, và **performance optimization** cho battery usage và map rendering. Frontend sử dụng Mapbox GL JS cho interactive map interface, trong khi backend xử lý location tracking, chat functionality, và privacy controls. Infrastructure được thiết kế để scale từ MVP đến production với auto-scaling capabilities.

### Platform and Infrastructure Choice

**Platform:** Vercel + Supabase

**Key Services:**
- **Vercel:** Frontend hosting, serverless functions, edge caching
- **Supabase:** PostgreSQL database, real-time subscriptions, authentication
- **Mapbox:** Map tiles và location services
- **Redis Cloud:** Real-time caching và session management
- **Cloudflare:** CDN và edge computing

**Deployment Host and Regions:** Vercel global edge network với primary regions US East, Europe, và Asia Pacific

**Rationale:**
- **Vercel:** Optimal cho React.js deployment với automatic scaling và edge functions
- **Supabase:** Built-in real-time subscriptions perfect cho WebSocket-like functionality
- **Cost-effective:** Pay-as-you-go model phù hợp cho startup
- **Developer Experience:** Excellent tooling và documentation
- **Performance:** Global edge network cho low-latency location updates

### Repository Structure

**Structure:** Monorepo với Nx workspace

**Monorepo Tool:** Nx

**Package Organization:**
```
apps/
  ├── web/          # React.js frontend
  ├── api/          # Node.js backend
  └── mobile/       # React Native (future)
packages/
  ├── shared/       # Shared types và utilities
  ├── ui/           # Shared UI components
  └── config/       # Shared configuration
```

**Rationale:**
- **Code Sharing:** Shared types và utilities giữa frontend/backend
- **Consistency:** Unified tooling và development experience
- **Scalability:** Easy to add mobile app và microservices
- **Performance:** Nx provides intelligent caching và build optimization

### High Level Architecture Diagram

```mermaid
graph TB
    subgraph "Client Layer"
        A[Web Browser] --> B[React App]
        B --> C[Mapbox GL JS]
        B --> D[WebSocket Client]
    end
    
    subgraph "Edge Layer"
        E[Vercel Edge Functions] --> F[CDN]
        G[Cloudflare Workers] --> H[Edge Caching]
    end
    
    subgraph "API Layer"
        I[Vercel Serverless Functions] --> J[Express API]
        J --> K[Socket.io Server]
        J --> L[Authentication]
    end
    
    subgraph "Data Layer"
        M[Supabase PostgreSQL] --> N[User Data]
        O[Redis Cloud] --> P[Real-time Cache]
        Q[Mapbox API] --> R[Map Services]
    end
    
    subgraph "External Services"
        S[Push Notifications]
        T[Email Service]
        U[Analytics]
    end
    
    B --> I
    D --> K
    J --> M
    J --> O
    C --> Q
    I --> S
    I --> T
    I --> U
```

### Architectural Patterns

- **Jamstack Architecture:** Static site generation với serverless APIs - _Rationale:_ Optimal performance và scalability cho content-heavy applications
- **Component-Based UI:** Reusable React components với TypeScript - _Rationale:_ Maintainability và type safety across large codebases
- **Repository Pattern:** Abstract data access logic - _Rationale:_ Enables testing và future database migration flexibility
- **Event-Driven Architecture:** WebSocket-based real-time updates - _Rationale:_ Enables instant location và chat updates
- **BFF Pattern:** Backend for Frontend pattern cho API optimization - _Rationale:_ Tailored APIs cho specific frontend needs
- **CQRS Pattern:** Command Query Responsibility Segregation - _Rationale:_ Optimize read/write operations cho location data

---

## Tech Stack

### Technology Stack Table

| Category | Technology | Version | Purpose | Rationale |
|----------|------------|---------|---------|-----------|
| Frontend Language | TypeScript | 5.0+ | Type-safe JavaScript development | Type safety, better IDE support, reduced runtime errors |
| Frontend Framework | React.js | 18.0+ | UI component library | Large ecosystem, excellent performance, component reusability |
| UI Component Library | Chakra UI | 2.8+ | Pre-built accessible components | Accessibility-first, consistent design system, rapid development |
| State Management | Zustand | 4.4+ | Lightweight state management | Simple API, TypeScript support, minimal boilerplate |
| Backend Language | TypeScript | 5.0+ | Type-safe server development | Shared types với frontend, better maintainability |
| Backend Framework | Express.js | 4.18+ | Web application framework | Mature ecosystem, middleware support, easy to learn |
| API Style | REST + WebSocket | - | HTTP APIs + real-time communication | REST cho CRUD operations, WebSocket cho real-time updates |
| Database | Supabase PostgreSQL | 15+ | Primary database | Built-in real-time subscriptions, excellent developer experience |
| Cache | Redis Cloud | 7.0+ | Real-time caching và sessions | High performance, pub/sub capabilities, session storage |
| File Storage | Supabase Storage | - | User uploads và assets | Integrated với database, automatic CDN, easy management |
| Authentication | Supabase Auth | - | User authentication | Built-in JWT, social logins, row-level security |
| Frontend Testing | Vitest + Testing Library | 1.0+ | Unit và integration testing | Fast execution, React testing utilities, great DX |
| Backend Testing | Jest + Supertest | 29.0+ | API testing | Comprehensive testing framework, HTTP assertions |
| E2E Testing | Playwright | 1.40+ | End-to-end testing | Cross-browser support, reliable automation, great debugging |
| Build Tool | Vite | 5.0+ | Frontend build tool | Extremely fast builds, HMR, optimized for React |
| Bundler | Vite (esbuild) | - | JavaScript bundling | Lightning fast, modern ES modules, tree shaking |
| IaC Tool | Terraform | 1.5+ | Infrastructure as Code | Multi-cloud support, version control, reproducible deployments |
| CI/CD | GitHub Actions | - | Continuous integration | Native GitHub integration, extensive marketplace |
| Monitoring | Sentry | - | Error tracking và performance | Real-time error monitoring, performance insights |
| Logging | Winston + Supabase Logs | - | Application logging | Structured logging, centralized log management |
| CSS Framework | Tailwind CSS | 3.3+ | Utility-first CSS | Rapid development, consistent design, small bundle size |

---

## Data Models

### User

**Purpose:** Core user entity với profile information và authentication data

**Key Attributes:**
- `id`: string - Unique user identifier
- `email`: string - User's email address (unique)
- `displayName`: string - User's display name
- `avatarUrl`: string - Profile picture URL
- `bio`: string - User's bio/description
- `createdAt`: Date - Account creation timestamp
- `lastSeenAt`: Date - Last activity timestamp
- `isOnline`: boolean - Current online status
- `batteryLevel`: number - Current battery percentage (optional)
- `status`: UserStatus - Current user status

**TypeScript Interface:**
```typescript
interface User {
  id: string;
  email: string;
  displayName: string;
  avatarUrl?: string;
  bio?: string;
  createdAt: Date;
  lastSeenAt: Date;
  isOnline: boolean;
  batteryLevel?: number;
  status: UserStatus;
  privacySettings: PrivacySettings;
}

enum UserStatus {
  AVAILABLE = 'available',
  BUSY = 'busy',
  AWAY = 'away',
  CUSTOM = 'custom'
}
```

**Relationships:**
- Has many Friendships (as user or friend)
- Has many LocationUpdates
- Has many Messages (as sender)
- Has many PrivacyZones
- Has many Notifications

### LocationUpdate

**Purpose:** Real-time location tracking với privacy controls

**Key Attributes:**
- `id`: string - Unique location update identifier
- `userId`: string - User who shared location
- `latitude`: number - GPS latitude coordinate
- `longitude`: number - GPS longitude coordinate
- `accuracy`: number - Location accuracy in meters
- `timestamp`: Date - When location was captured
- `isActive`: boolean - Whether location sharing is active
- `privacyRadius`: number - Sharing radius in meters
- `expiresAt`: Date - When location data expires (24h)

**TypeScript Interface:**
```typescript
interface LocationUpdate {
  id: string;
  userId: string;
  latitude: number;
  longitude: number;
  accuracy: number;
  timestamp: Date;
  isActive: boolean;
  privacyRadius: number;
  expiresAt: Date;
  metadata?: {
    speed?: number;
    heading?: number;
    altitude?: number;
  };
}
```

**Relationships:**
- Belongs to User
- Has many LocationShares (for friend-specific sharing)

### Friendship

**Purpose:** Friend relationships với privacy settings

**Key Attributes:**
- `id`: string - Unique friendship identifier
- `userId`: string - First user in friendship
- `friendId`: string - Second user in friendship
- `status`: FriendshipStatus - Request status
- `createdAt`: Date - Friendship creation timestamp
- `acceptedAt`: Date - When friendship was accepted
- `privacySettings`: FriendPrivacySettings - Friend-specific privacy

**TypeScript Interface:**
```typescript
interface Friendship {
  id: string;
  userId: string;
  friendId: string;
  status: FriendshipStatus;
  createdAt: Date;
  acceptedAt?: Date;
  privacySettings: FriendPrivacySettings;
}

enum FriendshipStatus {
  PENDING = 'pending',
  ACCEPTED = 'accepted',
  BLOCKED = 'blocked'
}

interface FriendPrivacySettings {
  canSeeLocation: boolean;
  canSendMessages: boolean;
  canSeeStatus: boolean;
  canSeeBattery: boolean;
  notificationPreferences: NotificationPreferences;
}
```

**Relationships:**
- Belongs to User (as user)
- Belongs to User (as friend)

### Message

**Purpose:** Chat messages trong bubble chat system

**Key Attributes:**
- `id`: string - Unique message identifier
- `senderId`: string - User who sent message
- `receiverId`: string - User who received message
- `content`: string - Message text content
- `timestamp`: Date - When message was sent
- `isRead`: boolean - Whether message has been read
- `locationContext`: LocationContext - Location when sent
- `messageType`: MessageType - Type of message

**TypeScript Interface:**
```typescript
interface Message {
  id: string;
  senderId: string;
  receiverId: string;
  content: string;
  timestamp: Date;
  isRead: boolean;
  locationContext?: LocationContext;
  messageType: MessageType;
  metadata?: {
    emoji?: string;
    attachmentUrl?: string;
    replyToId?: string;
  };
}

interface LocationContext {
  latitude: number;
  longitude: number;
  placeName?: string;
  address?: string;
}

enum MessageType {
  TEXT = 'text',
  LOCATION = 'location',
  EMOJI = 'emoji',
  SYSTEM = 'system'
}
```

**Relationships:**
- Belongs to User (as sender)
- Belongs to User (as receiver)

### PrivacyZone

**Purpose:** Geographic zones where location sharing is restricted

**Key Attributes:**
- `id`: string - Unique privacy zone identifier
- `userId`: string - User who owns the zone
- `name`: string - Zone name (e.g., "Home", "Work")
- `latitude`: number - Zone center latitude
- `longitude`: number - Zone center longitude
- `radius`: number - Zone radius in meters
- `isActive`: boolean - Whether zone is active
- `createdAt`: Date - Zone creation timestamp

**TypeScript Interface:**
```typescript
interface PrivacyZone {
  id: string;
  userId: string;
  name: string;
  latitude: number;
  longitude: number;
  radius: number;
  isActive: boolean;
  createdAt: Date;
  description?: string;
}
```

**Relationships:**
- Belongs to User

### Notification

**Purpose:** Push notifications và alerts

**Key Attributes:**
- `id`: string - Unique notification identifier
- `userId`: string - User who receives notification
- `type`: NotificationType - Type of notification
- `title`: string - Notification title
- `body`: string - Notification content
- `isRead`: boolean - Whether notification has been read
- `createdAt`: Date - When notification was created
- `data`: NotificationData - Additional notification data

**TypeScript Interface:**
```typescript
interface Notification {
  id: string;
  userId: string;
  type: NotificationType;
  title: string;
  body: string;
  isRead: boolean;
  createdAt: Date;
  data?: NotificationData;
}

enum NotificationType {
  FRIEND_REQUEST = 'friend_request',
  MESSAGE = 'message',
  LOCATION_ALERT = 'location_alert',
  BATTERY_LOW = 'battery_low',
  SYSTEM = 'system'
}

interface NotificationData {
  friendId?: string;
  messageId?: string;
  location?: LocationContext;
  actionUrl?: string;
}
```

**Relationships:**
- Belongs to User
