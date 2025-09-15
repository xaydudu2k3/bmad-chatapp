# Windows Batch Files Guide

This guide explains how to use the unified Windows batch file (`run.bat`) for easy project management.

## 🚀 Main Command

### `run.bat` - Interactive Development Manager
```cmd
# Double-click or run in command prompt
run.bat
```
**Features:**
- Interactive menu with 8 options
- Colorful interface with progress indicators
- Error handling and user feedback
- Background process management
- Server status checking

## 📋 Menu Options

### 1. Start Development (Frontend + Backend)
- Starts both servers simultaneously
- Opens separate command windows
- Shows progress and server URLs
- Frontend: http://localhost:5173
- Backend: http://localhost:3001

### 2. Start Frontend Only
- React development server only
- Hot reloading enabled
- Port: 5173

### 3. Start Backend Only
- Node.js API server only
- WebSocket server for real-time features
- Port: 3001

### 4. Run Tests
- Executes Vitest (frontend) + Jest (backend)
- Shows results for both test suites
- Stops on first failure with error details

### 5. Build for Production
- Builds frontend with Vite
- Compiles backend TypeScript
- Shows build progress and results
- Stops on first build failure

### 6. Clean Build Artifacts
- Removes all `node_modules` directories
- Removes `dist` build directories
- Cleans cache and temporary files
- Requires `npm install` after running

### 7. Show Server Status
- Checks if servers are running on expected ports
- Shows current server status
- Displays server URLs when running

### 8. Exit
- Clean exit with goodbye message

## 📋 Usage Tips

### Quick Start Workflow
1. **First time setup:**
   ```cmd
   run.bat → Option 6 (Clean) → Then run: npm install
   ```

2. **Daily development:**
   ```cmd
   run.bat → Option 1 (Start Development)
   ```

3. **Before commit:**
   ```cmd
   run.bat → Option 4 (Run Tests)
   run.bat → Option 5 (Build for Production)
   ```

### Menu Navigation
- Use number keys (1-8) to select options
- Menu loops until you choose Exit (8)
- Each option returns to main menu after completion
- Use `run.bat` anytime to access all functions

### Troubleshooting

**If run.bat doesn't work:**
- Make sure you're running from the project root directory
- Check that Node.js and npm are installed
- Try running commands manually: `npm run dev:web`

**If servers don't start:**
- Check if ports 5173 (frontend) or 3001 (backend) are available
- Kill existing processes: `netstat -ano | findstr :5173`
- Use Option 7 (Show Server Status) to check running processes
- Restart command prompt as administrator

### Server URLs
- **Frontend:** http://localhost:5173
- **Backend API:** http://localhost:3001
- **Health Check:** http://localhost:3001/health
- **WebSocket:** ws://localhost:3001 (for real-time features)

### Stopping Servers
- Press `Ctrl+C` in the command windows opened by run.bat
- Or close the command windows directly
- Use Option 7 to verify servers are stopped

## 🎯 Recommended Development Flow

1. **Start both servers:** `run.bat` → 1
2. **Work on features** (hot reloading updates automatically)
3. **Test changes:** `run.bat` → 4
4. **Build for production:** `run.bat` → 5
5. **Clean up when needed:** `run.bat` → 6
6. **Check server status:** `run.bat` → 7

## 📝 Notes

- `run.bat` assumes you're in the project root directory
- All operations show progress and error messages
- Background processes continue running when you close windows
- Use Option 7 to check server status anytime
- Menu interface provides clear visual feedback for all operations
