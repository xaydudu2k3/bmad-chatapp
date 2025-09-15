# Location-based Social ChatApp

A real-time location-based social application that enables users to share their location with friends and communicate through interactive map-based chat bubbles.

## Features

- **Real-time Location Sharing** with granular privacy controls
- **Interactive Map Interface** with Mapbox integration
- **Bubble Chat System** for contextual communication
- **Privacy-First Design** with comprehensive user controls
- **WebSocket-based Architecture** for instant updates
- **Responsive Design** for mobile and desktop

## Tech Stack

### Frontend
- **React 19** with TypeScript
- **Vite** for build tooling and development server
- **Tailwind CSS** for styling
- **Vitest** for testing
- **React Testing Library** for component testing

### Backend
- **Node.js** with Express.js
- **TypeScript** for type safety
- **Socket.io** for real-time communication
- **Supabase** for database and authentication
- **Redis** for caching and sessions

### Infrastructure
- **Vercel** for deployment and hosting
- **PostgreSQL** via Supabase
- **Redis Cloud** for caching

## Project Structure

```
location-chat-app/
├── apps/
│   ├── web/                 # React frontend application
│   └── api/                 # Node.js backend API
├── packages/
│   └── shared/              # Shared utilities and types
├── docs/
│   ├── prd/                 # Product requirements (sharded)
│   ├── stories/             # User stories
│   ├── architecture.md      # System architecture
│   └── front-end-spec.md    # UI/UX specifications
├── env.example              # Environment variables template
├── package.json             # Root workspace configuration
└── README.md
```

## Quick Start

### Prerequisites

- Node.js 18+ and npm 8+
- Git
- Supabase account (for database)
- Mapbox account (for maps)

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd location-chat-app
   ```

2. **Install dependencies**
   ```bash
   npm install
   ```

3. **Set up environment variables**
   ```bash
   cp env.example .env
   # Edit .env with your API keys and configuration
   ```

4. **Start development servers**
   ```bash
   npm run dev
   ```

   This will start both frontend (http://localhost:5173) and backend (http://localhost:3001)

   **For Windows users:** Use interactive batch file for easier management:
   ```cmd
   # Run interactive development manager
   run.bat

   # Then choose from menu:
   # 1. Start Development (Frontend + Backend)
   # 2. Start Frontend Only
   # 3. Start Backend Only
   ```

### Individual Services

```bash
# Frontend only
npm run dev:web

# Backend only
npm run dev:api
```

## Testing

```bash
# Run all tests
npm test

# Run tests in watch mode
npm run test:watch

# Run tests with UI
npm run test:ui
```

## Building for Production

```bash
# Build all services
npm run build

# Build frontend only
npm run build:web

# Build backend only
npm run build:api
```

## Scripts

- `npm run dev` - Start all development servers
- `npm run build` - Build all services for production
- `npm test` - Run all tests
- `npm run lint` - Lint all code
- `npm run clean` - Clean build artifacts

## API Documentation

The backend API provides REST endpoints and WebSocket events for:

- User authentication and profiles
- Real-time location sharing
- Chat messages and bubbles
- Friend management
- Privacy controls

## Windows Batch Files (Windows Users)

For easier project management on Windows, use the interactive batch file:

### Main Command
```cmd
run.bat           # Interactive development manager with menu
```

### Menu Options
1. **Start Development** - Both frontend & backend servers
2. **Start Frontend Only** - React dev server (http://localhost:5173)
3. **Start Backend Only** - Node.js API server (http://localhost:3001)
4. **Run Tests** - Execute all test suites
5. **Build Production** - Build for deployment
6. **Clean Artifacts** - Remove build files and cache
7. **Server Status** - Check running processes
8. **Exit** - Close manager

### Features
- **Interactive menu** - Choose from 8 different options
- **One-click access** - Double-click to access all functions
- **Visual feedback** - Colorful interface with progress indicators
- **Error handling** - Clear error messages and recovery options
- **Background processes** - Servers run independently
- **Status checking** - Monitor server health anytime

See `BATCH-FILES-README.md` for detailed usage instructions.

## Contributing

1. Follow the established coding standards
2. Write tests for new features
3. Update documentation as needed
4. Use conventional commit messages

## License

This project is licensed under the ISC License.

## Support

For questions or issues, please check the documentation in the `docs/` folder or create an issue in the repository.
