# Source Tree Structure

## Project Overview

```
bmad-chatapp/
├── apps/                           # Application packages
│   ├── web/                        # React frontend application
│   └── api/                        # Node.js backend application
├── packages/                       # Shared packages
│   └── shared/                     # Common utilities and types
├── docs/                           # Project documentation
├── scripts/                        # Development and build scripts
├── .bmad-core/                     # BMAD framework files
└── [root configuration files]      # Package.json, env, etc.
```

## Frontend Structure (apps/web/)

```
apps/web/
├── public/                         # Static assets
│   ├── index.html                  # HTML template
│   ├── favicon.ico                 # App icon
│   └── manifest.json               # PWA manifest
├── src/                            # Source code
│   ├── components/                 # Reusable UI components
│   │   ├── ui/                     # Basic UI components (Button, Input, etc.)
│   │   ├── chat/                   # Chat-related components
│   │   ├── map/                    # Map and location components
│   │   └── layout/                 # Layout components (Header, Sidebar, etc.)
│   ├── pages/                      # Page components (route handlers)
│   │   ├── Chat/                   # Chat page and sub-components
│   │   ├── Map/                    # Map view page
│   │   ├── Profile/                # User profile page
│   │   └── Auth/                   # Authentication pages
│   ├── hooks/                      # Custom React hooks
│   │   ├── useAuth.ts              # Authentication hook
│   │   ├── useLocation.ts          # Location tracking hook
│   │   ├── useSocket.ts            # Socket.io connection hook
│   │   └── useChat.ts              # Chat functionality hook
│   ├── services/                   # API and external service clients
│   │   ├── api.ts                  # API client configuration
│   │   ├── supabase.ts             # Supabase client
│   │   ├── socket.ts               # Socket.io client
│   │   └── mapbox.ts               # Mapbox service
│   ├── store/                      # State management
│   │   ├── auth.ts                 # Authentication state
│   │   ├── chat.ts                 # Chat state
│   │   ├── location.ts             # Location state
│   │   └── index.ts                # Store configuration
│   ├── types/                      # TypeScript type definitions
│   │   ├── auth.ts                 # Authentication types
│   │   ├── chat.ts                 # Chat message types
│   │   ├── location.ts             # Location and map types
│   │   └── api.ts                  # API response types
│   ├── utils/                      # Utility functions
│   │   ├── formatters.ts           # Data formatting utilities
│   │   ├── validators.ts           # Input validation
│   │   ├── constants.ts            # App constants
│   │   └── helpers.ts              # General helper functions
│   ├── styles/                     # Global styles and themes
│   │   ├── globals.css             # Global CSS
│   │   ├── variables.css           # CSS custom properties
│   │   └── components.css          # Component-specific styles
│   ├── assets/                     # Static assets (images, icons, etc.)
│   ├── App.tsx                     # Root application component
│   ├── main.tsx                    # Application entry point
│   └── vite-env.d.ts               # Vite type definitions
├── tests/                          # Test files
│   ├── components/                 # Component tests
│   ├── hooks/                      # Hook tests
│   ├── utils/                      # Utility tests
│   └── setup.ts                    # Test configuration
├── package.json                    # Frontend dependencies
├── vite.config.ts                  # Vite configuration
├── tsconfig.json                   # TypeScript configuration
├── tsconfig.node.json              # Node-specific TypeScript config
├── vitest.config.ts                # Vitest test configuration
└── .eslintrc.js                    # ESLint configuration
```

## Backend Structure (apps/api/)

```
apps/api/
├── src/                            # Source code
│   ├── controllers/                # Request handlers
│   │   ├── auth.controller.ts      # Authentication endpoints
│   │   ├── chat.controller.ts      # Chat message endpoints
│   │   ├── location.controller.ts  # Location-based endpoints
│   │   └── user.controller.ts      # User management endpoints
│   ├── middleware/                 # Express middleware
│   │   ├── auth.middleware.ts      # Authentication middleware
│   │   ├── validation.middleware.ts # Input validation
│   │   ├── rateLimit.middleware.ts # Rate limiting
│   │   └── error.middleware.ts     # Error handling
│   ├── routes/                     # API route definitions
│   │   ├── auth.routes.ts          # Authentication routes
│   │   ├── chat.routes.ts          # Chat routes
│   │   ├── location.routes.ts      # Location routes
│   │   ├── user.routes.ts          # User routes
│   │   └── index.ts                # Route aggregation
│   ├── services/                   # Business logic layer
│   │   ├── auth.service.ts         # Authentication logic
│   │   ├── chat.service.ts         # Chat business logic
│   │   ├── location.service.ts     # Location calculations
│   │   ├── user.service.ts         # User management
│   │   └── notification.service.ts # Push notifications
│   ├── models/                     # Data models and database schemas
│   │   ├── User.model.ts           # User data model
│   │   ├── ChatMessage.model.ts    # Chat message model
│   │   ├── Location.model.ts       # Location data model
│   │   └── index.ts                # Model exports
│   ├── database/                   # Database configuration and utilities
│   │   ├── supabase.ts             # Supabase client configuration
│   │   ├── redis.ts                # Redis client configuration
│   │   ├── migrations/             # Database migrations
│   │   └── seeds/                  # Database seed data
│   ├── socket/                     # Socket.io event handlers
│   │   ├── chat.socket.ts          # Chat event handlers
│   │   ├── location.socket.ts      # Location event handlers
│   │   ├── auth.socket.ts          # Authentication events
│   │   └── index.ts                # Socket configuration
│   ├── types/                      # TypeScript type definitions
│   │   ├── auth.types.ts           # Authentication types
│   │   ├── chat.types.ts           # Chat types
│   │   ├── location.types.ts       # Location types
│   │   └── api.types.ts            # API types
│   ├── utils/                      # Utility functions
│   │   ├── logger.ts               # Logging utility
│   │   ├── encryption.ts           # Encryption helpers
│   │   ├── validation.ts           # Data validation
│   │   ├── constants.ts            # Server constants
│   │   └── helpers.ts              # General helpers
│   ├── config/                     # Configuration files
│   │   ├── database.config.ts      # Database configuration
│   │   ├── auth.config.ts          # Authentication config
│   │   ├── socket.config.ts        # Socket.io configuration
│   │   └── app.config.ts           # Application configuration
│   ├── app.ts                      # Express app configuration
│   └── server.ts                   # Server entry point
├── tests/                          # Test files
│   ├── controllers/                # Controller tests
│   ├── services/                   # Service tests
│   ├── routes/                     # Route tests
│   ├── socket/                     # Socket tests
│   └── setup.ts                    # Test configuration
├── package.json                    # Backend dependencies
├── tsconfig.json                   # TypeScript configuration
├── jest.config.js                  # Jest test configuration
└── .eslintrc.js                    # ESLint configuration
```

## Shared Package Structure (packages/shared/)

```
packages/shared/
├── src/                            # Source code
│   ├── types/                      # Shared TypeScript types
│   │   ├── auth.types.ts           # Authentication types
│   │   ├── chat.types.ts           # Chat message types
│   │   ├── location.types.ts       # Location and geo types
│   │   ├── user.types.ts           # User profile types
│   │   └── index.ts                # Type exports
│   ├── utils/                      # Shared utility functions
│   │   ├── validation.ts           # Input validation schemas
│   │   ├── formatters.ts           # Data formatting
│   │   ├── constants.ts            # Shared constants
│   │   ├── geo.ts                  # Geographic calculations
│   │   └── index.ts                # Utility exports
│   ├── schemas/                    # Validation schemas
│   │   ├── auth.schema.ts          # Authentication schemas
│   │   ├── chat.schema.ts          # Chat message schemas
│   │   ├── location.schema.ts      # Location schemas
│   │   └── index.ts                # Schema exports
│   └── index.ts                    # Package entry point
├── package.json                    # Shared package dependencies
├── tsconfig.json                   # TypeScript configuration
└── .eslintrc.js                    # ESLint configuration
```

## Documentation Structure (docs/)

```
docs/
├── architecture/                   # Architecture documentation
│   ├── tech-stack.md               # Technology stack decisions
│   ├── coding-standards.md         # Code standards and conventions
│   ├── source-tree.md              # This file - project structure
│   ├── api-design.md               # API design principles
│   └── database-schema.md          # Database design
├── stories/                        # User stories and development tasks
│   ├── 1.1.project-setup.story.md # Setup and environment
│   ├── 1.2.authentication.story.md # User authentication
│   └── [other stories]             # Feature development stories
├── prd/                            # Product requirements (sharded)
├── api/                            # API documentation
├── deployment/                     # Deployment guides
└── [other docs]                    # Additional documentation
```

## Scripts Structure (scripts/)

```
scripts/
├── dev/                            # Development scripts
│   ├── setup.js                    # Initial project setup
│   ├── reset-db.js                 # Database reset utility
│   └── seed-data.js                # Test data seeding
├── build/                          # Build scripts
│   ├── build-all.js                # Build entire project
│   ├── build-frontend.js           # Frontend build only
│   └── build-backend.js            # Backend build only
├── test/                           # Testing scripts
│   ├── run-all-tests.js            # Run complete test suite
│   └── test-db.js                  # Database connection test
└── deploy/                         # Deployment scripts
    ├── deploy-staging.js           # Staging deployment
    └── deploy-production.js        # Production deployment
```

## Root Configuration Files

```
bmad-chatapp/
├── package.json                    # Root package.json (workspaces)
├── .env                            # Environment variables
├── .env.example                    # Environment template
├── .gitignore                      # Git ignore rules
├── .eslintrc.js                    # Root ESLint configuration
├── .prettierrc                     # Prettier configuration
├── tsconfig.json                   # Root TypeScript configuration
├── README.md                       # Project documentation
├── LICENSE                         # Project license
└── .github/                        # GitHub workflows and templates
    ├── workflows/                  # CI/CD workflows
    │   ├── test.yml                # Test automation
    │   └── deploy.yml              # Deployment automation
    └── PULL_REQUEST_TEMPLATE.md    # PR template
```

## File Naming Conventions

### Components
- **React Components**: PascalCase (`MessageBubble.tsx`, `LocationPicker.tsx`)
- **Component Files**: Include component name + extension
- **Test Files**: `ComponentName.test.tsx`
- **Story Files**: `ComponentName.stories.tsx` (if using Storybook)

### Services and Utilities
- **Service Files**: camelCase with `.service.ts` suffix (`auth.service.ts`)
- **Utility Files**: camelCase with `.utils.ts` or `.helpers.ts` suffix
- **Type Files**: camelCase with `.types.ts` suffix
- **Config Files**: camelCase with `.config.ts` suffix

### API Routes
- **Route Files**: kebab-case with `.routes.ts` suffix (`chat-messages.routes.ts`)
- **Controller Files**: kebab-case with `.controller.ts` suffix
- **Middleware Files**: kebab-case with `.middleware.ts` suffix

## Import Path Aliases

### Frontend (apps/web/)
```typescript
// Configured in vite.config.ts and tsconfig.json
import { Button } from '@/components/ui/Button';
import { useAuth } from '@/hooks/useAuth';
import { ChatMessage } from '@/types/chat';
import { formatMessage } from '@/utils/formatters';
```

### Backend (apps/api/)
```typescript
// Configured in tsconfig.json
import { AuthController } from '@/controllers/auth.controller';
import { AuthService } from '@/services/auth.service';
import { User } from '@/models/User.model';
import { logger } from '@/utils/logger';
```

### Shared Package
```typescript
// From other packages
import { ChatMessage, LocationData } from '@bmad/shared/types';
import { validateMessage } from '@bmad/shared/utils';
```

## Development Workflow

### Adding New Features
1. **Create Feature Branch**: `feature/feature-name`
2. **Add Types**: Update shared types if needed
3. **Backend First**: Implement API endpoints and tests
4. **Frontend Integration**: Build UI components and integration
5. **E2E Testing**: Add end-to-end test coverage
6. **Documentation**: Update relevant documentation

### File Creation Order
1. **Types** - Define data structures first
2. **Schemas** - Add validation schemas
3. **Models** - Create data models (backend)
4. **Services** - Implement business logic
5. **Controllers/Routes** - Add API endpoints
6. **Components** - Build UI components
7. **Tests** - Add comprehensive test coverage

This structure supports scalable development while maintaining clear separation of concerns and enabling efficient collaboration across the development team.
