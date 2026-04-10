# OpenClaw Skills Collection

🚀 一套完整的自动化技能集合，包含浏览器控制、钱包自动化、屏幕操作和空投薅羊毛。

## 📦 包含技能

### 1. Browser Automation MCP
Chrome DevTools MCP 浏览器自动化，通过 MCP 协议实现完全的浏览器控制。

### 2. Wallet Automation
MetaMask 钱包自动化，自动连接 DApp、签名、交易确认。

### 3. Screen Automation
屏幕自动化，截图、AI识图、模拟鼠标键盘操作。

### 4. Airdrop Farming
空投自动化，发现、注册、交互空投项目，追踪收益。

---

## 快速开始

### 安装

```bash
npm install -g mcporter
mcporter config add chrome-devtools --command npx --args '["-y", "chrome-devtools-mcp@latest"]'
```

### 启动 Chrome 调试模式

```powershell
Start-Process "C:\Program Files\Google\Chrome\Application\chrome.exe" -ArgumentList "--remote-debugging-port=9222", "--user-data-dir=$env:USERPROFILE\chrome-debug-profile"
```

### 测试

```bash
mcporter call chrome-devtools navigate_page url="https://example.com"
mcporter call chrome-devtools take_screenshot filePath="test.png"
```

## 功能

- ✅ 页面导航
- ✅ 元素点击
- ✅ 表单填写
- ✅ 截图
- ✅ 执行 JavaScript
- ✅ 网络请求监控
- ✅ 控制台日志
- ✅ MetaMask 钱包交互

## 文件结构

```
browser-automation-mcp/
├── SKILL.md              # 技能文档
├── README.md             # 说明文件
├── scripts/              # 脚本
│   └── start-chrome-debug.ps1
├── references/           # 参考资料
│   └── tool-reference.md
└── examples/             # 示例
    └── dapp-automation.md
```

## 许可证

MIT
