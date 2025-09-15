# Technology Stack

## Frontend Stack

### Core Framework
- **React.js**: 19.0+ - Modern UI library with concurrent features
- **TypeScript**: 5.0+ - Type safety and developer experience
- **Vite**: 5.0+ - Fast build tool with HMR

### UI & Styling
- **CSS Modules** or **Styled Components** - Component-scoped styling
- **Tailwind CSS** - Utility-first CSS framework (optional)

### State Management
- **React Context** - Built-in state management for simple cases
- **Zustand** - Lightweight state management for complex state
- **React Query/TanStack Query** - Server state management

### Real-time Communication
- **Socket.io Client** - WebSocket communication with backend

### Maps & Location
- **Mapbox GL JS** - Interactive maps and location services
- **Geolocation API** - Browser location access

### Development Tools
- **Vite Dev Server** - Hot module replacement
- **React Developer Tools** - Debugging
- **TypeScript Language Server** - IDE support

## Backend Stack

### Runtime & Framework
- **Node.js**: 18.0+ - JavaScript runtime
- **Express.js**: 4.18+ - Web application framework
- **TypeScript**: 5.0+ - Type safety across the stack

### Real-time Communication
- **Socket.io**: 4.0+ - WebSocket server for real-time features

### Database & Storage
- **Supabase**: PostgreSQL 15+ - Primary database with real-time subscriptions
- **Redis Cloud**: 7.0+ - Caching and session storage

### Authentication & Security
- **Supabase Auth** - User authentication and authorization
- **JWT** - Token-based authentication
- **bcrypt** - Password hashing

### Development Tools
- **Nodemon** - Auto-restart on file changes
- **ts-node** - TypeScript execution
- **Express Rate Limit** - API rate limiting

## Shared/Common

### Package Management
- **npm workspaces** - Monorepo management
- **Node.js**: 18.0+ - Consistent across environments

### Code Quality
- **ESLint**: 8.0+ - Code linting
- **Prettier**: 3.0+ - Code formatting
- **Husky** - Git hooks for code quality

### Testing
- **Vitest** - Frontend testing framework
- **Jest** - Backend testing framework
- **Playwright** - E2E testing
- **Testing Library** - Component testing utilities

### Build & Deployment
- **Vite** - Frontend bundling
- **TypeScript Compiler** - Backend compilation
- **Docker** - Containerization (future)

## Environment & Infrastructure

### Development
- **Hot Module Replacement** - Instant updates during development
- **Source Maps** - Debugging support
- **Environment Variables** - Configuration management

### Production (Future)
- **Vercel/Netlify** - Frontend hosting
- **Railway/Render** - Backend hosting
- **Supabase Cloud** - Database hosting
- **Redis Cloud** - Cache hosting

## Version Requirements

### Minimum Versions
```json
{
  "node": ">=18.0.0",
  "npm": ">=8.0.0",
  "react": ">=19.0.0",
  "typescript": ">=5.0.0",
  "express": ">=4.18.0",
  "socket.io": ">=4.0.0"
}
```

### Browser Support
- **Modern Browsers**: Chrome 90+, Firefox 88+, Safari 14+, Edge 90+
- **Mobile**: iOS Safari 14+, Chrome Mobile 90+
- **No IE Support** - Modern JavaScript features required

## Technology Decisions

### Why React 19?
- Concurrent features for better UX
- Server Components preparation
- Excellent TypeScript integration
- Large ecosystem and community

### Why Supabase over MongoDB?
- PostgreSQL reliability and ACID compliance
- Built-in real-time subscriptions
- Integrated authentication
- Better relational data modeling for chat features
- Excellent TypeScript support

### Why Socket.io?
- Reliable WebSocket implementation
- Fallback to polling if needed
- Room-based messaging perfect for location-based chat
- Excellent error handling and reconnection

### Why Vite over CRA?
- Significantly faster development builds
- Modern ES modules approach
- Better TypeScript support
- Smaller bundle sizes
- Active development and maintenance
