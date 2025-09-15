# QA Agent + Playwright MCP Quick Start

## 🚀 **Bắt đầu nhanh với QA Agent và Playwright MCP**

### 1. **Kích hoạt QA Agent**
```bash
# Trong BMad Orchestrator
*agent qa
```

### 2. **Xem danh sách commands**
```bash
*help
```

## 🎯 **Workflow Testing cơ bản**

### **Tạo và chạy test cho một story:**
```bash
# 1. Tạo test scenarios
*test-generate authentication-flow

# 2. Chạy tests
*test-run authentication-flow

# 3. Phân tích coverage
*test-coverage authentication-flow

# 4. Debug nếu có lỗi
*test-debug failing-test-name
```

### **Browser automation:**
```bash
# Mở browser
*browser-open

# Navigate đến trang
*browser-navigate http://localhost:5173

# Chụp screenshot
*browser-screenshot
```

### **Review và quality gate:**
```bash
# Review story
*review authentication-feature

# Tạo quality gate
*gate authentication-feature
```

## 📋 **Commands Thường dùng**

### **Test Generation & Execution**
- `*test-generate {story}` - Tạo test scenarios
- `*test-run {story}` - Chạy tests
- `*test-smoke` - Chạy smoke tests
- `*test-debug {test}` - Debug failing test

### **Browser Control**
- `*browser-open` - Mở browser
- `*browser-navigate {url}` - Navigate
- `*browser-screenshot` - Chụp ảnh

### **Analysis & Reporting**
- `*test-coverage {story}` - Phân tích coverage
- `*review {story}` - Review tổng thể
- `*trace {story}` - Map requirements
- `*gate {story}` - Quality gate

## 🎪 **Ví dụ thực tế**

### **Test Authentication Flow:**
```bash
*agent qa
*test-generate authentication-flow
*test-run authentication-flow
*browser-open
*browser-navigate http://localhost:5173/login
*browser-screenshot
*review authentication-feature
*gate authentication-feature
```

### **Test Location Sharing:**
```bash
*test-generate location-sharing
*test-run location-sharing
*test-mobile location-sharing
*test-coverage location-sharing
```

### **Debug Failing Test:**
```bash
*test-run chat-system
*test-debug chat-message-test
*browser-open
*browser-navigate http://localhost:5173/chat
```

## ⚡ **Tips & Tricks**

### **Auto-Run Mode**
Enable trong Cursor Settings để thực hiện tự động mà không cần confirm.

### **Parallel Testing**
```bash
*test-run auth chat location
```

### **Performance Testing**
```bash
*test-performance http://localhost:5173
```

### **Mobile Testing**
```bash
*test-mobile friend-management
```

## 🔍 **Troubleshooting**

### **MCP Server không connect:**
1. Restart Cursor AI
2. Check Settings → Tools and Integration
3. Verify `.cursor/mcp.json` config

### **Tests fail:**
1. Run `*test-debug {test-name}`
2. Check browser console with `*browser-open`
3. Verify test selectors

### **Performance issues:**
1. Check development server is running
2. Verify mock services
3. Monitor browser resources

## 📊 **Integration với BMad Workflow**

### **Story Development Flow:**
```
Story Created → *review → *test-generate → *test-run → *gate → Deploy
```

### **Bug Fix Flow:**
```
Bug Reported → *test-debug → *browser-open → Fix → *test-run → *gate
```

### **Feature Testing Flow:**
```
Feature Ready → *test-generate → *test-coverage → *test-smoke → *review
```

---

## 🎉 **Bắt đầu nào!**

1. **Restart Cursor AI** để load MCP servers
2. **Activate QA Agent:** `*agent qa`
3. **Start testing:** `*test-generate your-first-story`

**Happy Testing! 🧪**
