# Coding Standards

## General Principles

### Code Quality
- **Readable over Clever** - Code should be self-documenting
- **Consistent Formatting** - Use Prettier for automatic formatting
- **Type Safety First** - Leverage TypeScript fully, avoid `any`
- **Error Handling** - Always handle errors explicitly
- **Performance Aware** - Write efficient code, but prioritize readability

### File Organization
- **Single Responsibility** - One component/function per file when reasonable
- **Clear Naming** - Use descriptive names for files, functions, and variables
- **Consistent Structure** - Follow established patterns within the project

## TypeScript Standards

### Type Definitions
```typescript
// ✅ Good - Explicit interface definitions
interface User {
  id: string;
  email: string;
  displayName: string;
  location?: GeoLocation;
  createdAt: Date;
}

// ❌ Bad - Using any
const userData: any = fetchUser();

// ✅ Good - Proper type annotations
const fetchUser = async (id: string): Promise<User> => {
  // implementation
};
```

### Naming Conventions
- **Interfaces**: PascalCase with descriptive names (`UserProfile`, `ChatMessage`)
- **Types**: PascalCase (`MessageType`, `LocationData`)
- **Enums**: PascalCase (`MessageStatus`, `UserRole`)
- **Variables/Functions**: camelCase (`userId`, `sendMessage`)
- **Constants**: SCREAMING_SNAKE_CASE (`API_BASE_URL`, `MAX_MESSAGE_LENGTH`)

### Import Organization
```typescript
// 1. Node modules
import React from 'react';
import { Socket } from 'socket.io';

// 2. Internal modules (absolute paths)
import { UserService } from '@/services/UserService';
import { ChatMessage } from '@/types/chat';

// 3. Relative imports
import './Component.css';
```

## React Standards

### Component Structure
```typescript
// ✅ Good component structure
interface MessageBubbleProps {
  message: ChatMessage;
  isOwn: boolean;
  onReply?: (message: ChatMessage) => void;
}

const MessageBubble: React.FC<MessageBubbleProps> = ({ 
  message, 
  isOwn, 
  onReply 
}) => {
  // Hooks at the top
  const [isHovered, setIsHovered] = useState(false);
  
  // Event handlers
  const handleReplyClick = useCallback(() => {
    onReply?.(message);
  }, [message, onReply]);
  
  // Render
  return (
    <div className={`message-bubble ${isOwn ? 'own' : 'other'}`}>
      {/* component content */}
    </div>
  );
};

export default MessageBubble;
```

### Hooks Usage
- **Custom Hooks** - Extract complex logic into reusable hooks
- **Dependency Arrays** - Always specify dependencies correctly
- **Cleanup** - Properly cleanup subscriptions and timeouts

```typescript
// ✅ Good custom hook
const useLocationTracking = (enabled: boolean) => {
  const [location, setLocation] = useState<GeoLocation | null>(null);
  const [error, setError] = useState<string | null>(null);
  
  useEffect(() => {
    if (!enabled) return;
    
    const watchId = navigator.geolocation.watchPosition(
      (position) => setLocation({
        lat: position.coords.latitude,
        lng: position.coords.longitude
      }),
      (error) => setError(error.message)
    );
    
    return () => navigator.geolocation.clearWatch(watchId);
  }, [enabled]);
  
  return { location, error };
};
```

## Backend Standards

### API Design
```typescript
// ✅ Good API endpoint structure
app.post('/api/v1/messages', authenticateUser, async (req, res) => {
  try {
    const { content, locationId } = req.body;
    
    // Validation
    if (!content || !locationId) {
      return res.status(400).json({
        error: 'Missing required fields',
        details: { content: !content, locationId: !locationId }
      });
    }
    
    const message = await MessageService.create({
      content,
      locationId,
      userId: req.user.id
    });
    
    res.status(201).json({ data: message });
  } catch (error) {
    logger.error('Failed to create message:', error);
    res.status(500).json({ error: 'Internal server error' });
  }
});
```

### Error Handling
```typescript
// ✅ Good error handling
class MessageService {
  static async create(data: CreateMessageData): Promise<ChatMessage> {
    try {
      const result = await supabase
        .from('messages')
        .insert(data)
        .select()
        .single();
      
      if (result.error) {
        throw new DatabaseError(result.error.message);
      }
      
      return result.data;
    } catch (error) {
      if (error instanceof DatabaseError) {
        throw error;
      }
      throw new ServiceError('Failed to create message', error);
    }
  }
}
```

## Database Standards

### Table Naming
- **Tables**: snake_case, plural (`users`, `chat_messages`, `location_bubbles`)
- **Columns**: snake_case (`user_id`, `created_at`, `display_name`)
- **Foreign Keys**: `{table}_id` format (`user_id`, `location_id`)

### SQL Queries
```sql
-- ✅ Good query structure
SELECT 
  m.id,
  m.content,
  m.created_at,
  u.display_name,
  u.avatar_url
FROM chat_messages m
INNER JOIN users u ON m.user_id = u.id
WHERE m.location_id = $1
  AND m.created_at > NOW() - INTERVAL '24 hours'
ORDER BY m.created_at DESC
LIMIT 50;
```

## Testing Standards

### Unit Tests
```typescript
// ✅ Good test structure
describe('MessageService', () => {
  describe('create', () => {
    it('should create message with valid data', async () => {
      // Arrange
      const messageData = {
        content: 'Hello world',
        locationId: 'loc-123',
        userId: 'user-456'
      };
      
      // Act
      const result = await MessageService.create(messageData);
      
      // Assert
      expect(result).toMatchObject({
        content: 'Hello world',
        locationId: 'loc-123',
        userId: 'user-456'
      });
      expect(result.id).toBeDefined();
      expect(result.createdAt).toBeInstanceOf(Date);
    });
    
    it('should throw error with invalid data', async () => {
      // Arrange
      const invalidData = { content: '' };
      
      // Act & Assert
      await expect(MessageService.create(invalidData))
        .rejects
        .toThrow('Missing required fields');
    });
  });
});
```

### Component Tests
```typescript
// ✅ Good component test
describe('MessageBubble', () => {
  const mockMessage: ChatMessage = {
    id: '1',
    content: 'Test message',
    userId: 'user-1',
    createdAt: new Date()
  };
  
  it('should render message content', () => {
    render(<MessageBubble message={mockMessage} isOwn={false} />);
    
    expect(screen.getByText('Test message')).toBeInTheDocument();
  });
  
  it('should call onReply when reply button clicked', () => {
    const mockOnReply = jest.fn();
    render(
      <MessageBubble 
        message={mockMessage} 
        isOwn={false} 
        onReply={mockOnReply} 
      />
    );
    
    fireEvent.click(screen.getByRole('button', { name: /reply/i }));
    
    expect(mockOnReply).toHaveBeenCalledWith(mockMessage);
  });
});
```

## Git Standards

### Commit Messages
```
feat: add real-time location sharing
fix: resolve message ordering issue
docs: update API documentation
refactor: extract location utils to shared package
test: add integration tests for chat system
```

### Branch Naming
- **Features**: `feature/location-sharing`
- **Fixes**: `fix/message-timestamp-bug`
- **Chores**: `chore/update-dependencies`

## Performance Standards

### Frontend Performance
- **Lazy Loading** - Use React.lazy for route-based code splitting
- **Memoization** - Use React.memo, useMemo, useCallback appropriately
- **Bundle Size** - Monitor and optimize bundle sizes
- **Image Optimization** - Compress and serve appropriate formats

### Backend Performance
- **Database Queries** - Use indexes, avoid N+1 queries
- **Caching** - Implement Redis caching for frequently accessed data
- **Rate Limiting** - Protect APIs from abuse
- **Connection Pooling** - Efficient database connection management

## Security Standards

### Input Validation
```typescript
// ✅ Good input validation
const createMessageSchema = z.object({
  content: z.string().min(1).max(1000),
  locationId: z.string().uuid(),
  attachments: z.array(z.string().url()).optional()
});

app.post('/api/messages', (req, res) => {
  try {
    const validatedData = createMessageSchema.parse(req.body);
    // Process validated data
  } catch (error) {
    return res.status(400).json({ error: 'Invalid input data' });
  }
});
```

### Authentication
- **JWT Tokens** - Short-lived access tokens with refresh tokens
- **Password Security** - Bcrypt with appropriate salt rounds
- **HTTPS Only** - All production traffic over HTTPS
- **CORS Configuration** - Properly configured cross-origin requests

## Documentation Standards

### Code Comments
```typescript
/**
 * Calculates the distance between two geographic points using the Haversine formula
 * @param point1 - First geographic coordinate
 * @param point2 - Second geographic coordinate
 * @returns Distance in kilometers
 */
const calculateDistance = (point1: GeoLocation, point2: GeoLocation): number => {
  // Implementation with clear variable names
};

// Explain complex business logic
// This threshold determines when users are considered "nearby" for chat bubbles
const PROXIMITY_THRESHOLD_KM = 0.5;
```

### API Documentation
- **OpenAPI/Swagger** - Document all endpoints
- **Request/Response Examples** - Include realistic examples
- **Error Codes** - Document all possible error responses
- **Authentication** - Clear auth requirements for each endpoint
