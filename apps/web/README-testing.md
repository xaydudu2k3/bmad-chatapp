# Testing Guide - Location Chat App

## Overview
[fptm-batch-1] Comprehensive testing setup with Playwright MCP integration
author: quannvm1

Hướng dẫn chi tiết để setup và sử dụng hệ thống testing cho Location Chat App với tích hợp Playwright MCP và QA Agent.

## 🚀 Quick Start

### 1. Cài đặt Dependencies
```bash
cd apps/web
npm install
```

### 2. Chạy Development Server
```bash
npm run dev
```

### 3. Chạy Tests
```bash
# Chạy tất cả E2E tests
npm run test:e2e

# Chạy tests với UI
npm run test:e2e:ui

# Debug tests
npm run test:e2e:debug

# Xem test report
npm run test:e2e:report
```

## 🛠️ Cấu hình Playwright MCP

### Cách setup chuẩn với Cursor AI

1. **Cài đặt package chuẩn:**
```bash
npm install --save-dev @playwright/mcp
```

2. **Tạo file cấu hình:**
File `.cursor/mcp.json` đã được tạo với cấu hình:
```json
{
  "mcpServers": {
    "playwright": {
      "command": "npx",
      "args": ["@playwright/mcp@latest"]
    }
  }
}
```

3. **Restart Cursor AI** để load MCP server

4. **Kiểm tra trong Cursor Settings → Tools and Integration** để đảm bảo Playwright MCP đã được enable

### File cấu hình chính
- `playwright.config.ts` - Cấu hình Playwright test runner
- `.cursor/mcp.json` - Cấu hình MCP server cho Cursor AI

### MCP Tools Available trong Cursor AI
- **Browser Control** - Điều khiển browser, click, form fill, navigation
- **Test Generation** - Tạo test scenarios từ user stories
- **Debug Support** - AI-powered debugging và suggestions
- **Performance Testing** - Kiểm tra performance metrics

## 🧪 Test Categories

### 1. Authentication Tests
```bash
npx playwright test tests/auth/
```
- Đăng ký tài khoản
- Đăng nhập/đăng xuất
- Reset password
- Session management

### 2. Location Sharing Tests
```bash
npx playwright test tests/location/
```
- Geolocation permissions
- Location accuracy
- Map interactions
- Privacy controls

### 3. Chat System Tests
```bash
npx playwright test tests/chat/
```
- Real-time messaging
- Message history
- File sharing
- Emoji support

### 4. Friend Management Tests
```bash
npx playwright test tests/friends/
```
- Friend search
- Friend requests
- Privacy settings
- Friend list management

## 🤖 Cursor AI Integration

### Sử dụng Playwright MCP trong Cursor AI

Sau khi setup xong, bạn có thể sử dụng Cursor AI để:

**Tạo test tự động:**
```
"Generate a Playwright test for user login flow"
```

**Debug test issues:**
```
"Fix this failing test - user registration not working"
```

**Analyze test coverage:**
```
"Review test coverage for chat functionality"
```

**Browser automation:**
```
"Navigate to login page and fill the form with test data"
```

### Auto-Run Mode (Tùy chọn)
Trong Cursor Settings, bạn có thể enable Auto-Run Mode để thực hiện các bước tự động mà không cần xác nhận từng lần.

### QA Agent Integration (Optional)

Nếu bạn muốn tích hợp với QA agent trong BMad Orchestrator:
```bash
# Trong BMad Orchestrator
*agent qa
*qa review location-sharing-feature
*qa gate chat-system-feature
*qa trace authentication-requirements
```

### QA Review Process
1. **Review**: Phân tích story và tạo test scenarios
2. **Gate**: Quyết định quality gate (PASS/CONCERNS/FAIL)
3. **Trace**: Map requirements với test cases

## 📊 Test Reports

### HTML Reports
```bash
npm run test:e2e:report
```
- Test execution results
- Screenshots for failures
- Performance metrics
- Coverage reports

### QA Integration Reports
- Tự động cập nhật vào story files
- Quality gate decisions
- Risk assessment matrices

## 🔧 Development Workflow

### 1. Tạo Test Scenarios
```typescript
// tests/example.spec.ts
test.describe('Feature Name', () => {
  test('should handle scenario', async ({ page }) => {
    // Given
    await page.goto('/');

    // When
    await page.click('[data-testid="action"]');

    // Then
    await expect(page.locator('[data-testid="result"]')).toBeVisible();
  });
});
```

### 2. Mock External Services
```typescript
// Mock geolocation
await context.grantPermissions(['geolocation']);
await page.setGeolocation({ latitude: 21.0278, longitude: 105.8342 });

// Mock WebSocket
await page.route('ws://localhost:8080', (ws) => {
  // Mock WebSocket responses
});
```

### 3. Test Data Management
```typescript
// Use test data fixtures
const testUser = {
  email: 'test@example.com',
  password: 'password123',
  location: { lat: 21.0278, lng: 105.8342 }
};
```

## 🚨 Troubleshooting

### Common Issues

#### 1. Browser Installation
```bash
npx playwright install
```

#### 2. Port Conflicts
```bash
# Check if port 5173 is available
netstat -ano | findstr :5173
```

#### 3. Test Timeouts
```typescript
// Increase timeout in playwright.config.ts
use: {
  actionTimeout: 10000,
  navigationTimeout: 30000,
},
```

#### 4. MCP Connection Issues
```bash
# Restart MCP server
npm run test:mcp
```

## 📈 Performance Testing

### Load Testing
```typescript
test.describe('Performance Tests', () => {
  test('should handle multiple users', async ({ page, browser }) => {
    // Create multiple browser contexts
    const contexts = await Promise.all(
      Array(10).fill(null).map(() => browser.newContext())
    );

    // Test concurrent users
  });
});
```

### Memory Usage Monitoring
```typescript
test('should not have memory leaks', async ({ page }) => {
  // Monitor memory usage
  const metrics = await page.metrics();
  expect(metrics.JSHeapUsedSize).toBeLessThan(50000000); // 50MB
});
```

## 🔒 Security Testing

### Input Validation
```typescript
test('should prevent XSS attacks', async ({ page }) => {
  const maliciousInput = '<script>alert("xss")</script>';

  await page.fill('[data-testid="input"]', maliciousInput);
  await page.click('[data-testid="submit"]');

  // Verify script is not executed
  await expect(page.locator('text="xss"')).not.toBeVisible();
});
```

## 📱 Mobile Testing

### Device Emulation
```typescript
test.use({ viewport: { width: 375, height: 667 } }); // iPhone SE

test('should work on mobile', async ({ page }) => {
  await page.goto('/');
  // Test mobile-specific interactions
});
```

## 🔄 CI/CD Integration

### GitHub Actions Example
```yaml
name: E2E Tests
on: [push, pull_request]

jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: actions/setup-node@v3
        with:
          node-version: '18'
      - run: npm ci
      - run: npm run test:e2e
      - uses: actions/upload-artifact@v3
        if: always()
        with:
          name: test-results
          path: test-results/
```

## 📚 Best Practices

### Test Organization
- Group tests by feature
- Use descriptive test names
- Follow AAA pattern (Arrange, Act, Assert)
- Keep tests independent

### Code Quality
- Use data-testid attributes for selectors
- Avoid flaky selectors (CSS classes that change)
- Mock external dependencies
- Clean up test data after execution

### Maintenance
- Regular test execution
- Update tests when UI changes
- Monitor test execution time
- Review and remove obsolete tests

## 🎯 Success Metrics

### Coverage Goals
- Functional coverage: > 90%
- Edge case coverage: > 80%
- Error handling coverage: > 95%

### Performance Benchmarks
- Test execution time: < 10 minutes
- Page load time: < 3 seconds
- Memory usage: < 100MB

### Quality Gates
- All critical tests pass
- No high-severity bugs
- Performance meets baseline
- Security scan passes

---

## 📞 Support

Nếu gặp vấn đề với testing setup:

1. Kiểm tra [Troubleshooting](#-troubleshooting) section
2. Review test execution logs
3. Check browser console for errors
4. Verify environment configuration

## 🔗 Related Documentation

- [BMad Orchestrator Guide](../../docs/bmad-orchestrator.md)
- [QA Agent Documentation](../../.bmad-core/agents/qa.md)
- [Project Requirements](../../docs/prd/)
- [Architecture Documentation](../../docs/architecture/)

---

**Version**: 1.0
**Last Updated**: {current-date}
**Author**: quannvm1
