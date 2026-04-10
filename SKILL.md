---
name: browser-automation-mcp
description: |
  Chrome DevTools MCP 浏览器自动化技能。通过 MCP (Model Context Protocol) 连接 Chrome 浏览器，
  实现页面导航、元素点击、表单填写、截图等完全自动化操作。
  触发场景：需要自动化操作网页、DApp、表单提交、数据抓取、MetaMask 钱包交互等。
  Keywords: browser, chrome, automation, MCP, DevTools, 网页自动化, 浏览器控制, DApp, MetaMask.
---

# Browser Automation MCP - Chrome 浏览器自动化

## 概述

本技能通过 Chrome DevTools Protocol (CDP) 和 MCP 协议实现对 Chrome 浏览器的完全自动化控制。
支持导航、点击、填写表单、截图、执行 JavaScript 等操作。

## 工作原理

```
AI Agent → mcporter CLI → chrome-devtools-mcp → Chrome (调试端口 9222)
```

## 前置要求

1. **Chrome 浏览器** - 最新稳定版
2. **Node.js** - v20.19 或更高
3. **mcporter CLI** - MCP 工具

## 安装步骤

### 1. 安装 mcporter CLI

```bash
npm install -g mcporter
```

### 2. 配置 chrome-devtools-mcp

```bash
mcporter config add chrome-devtools --command npx --args '["-y", "chrome-devtools-mcp@latest"]'
```

### 3. 启动 Chrome 调试模式

```powershell
# Windows
Start-Process "C:\Program Files\Google\Chrome\Application\chrome.exe" -ArgumentList "--remote-debugging-port=9222", "--user-data-dir=$env:USERPROFILE\chrome-debug-profile"

# macOS
/Applications/Google\ Chrome.app/Contents/MacOS/Google\ Chrome --remote-debugging-port=9222 --user-data-dir=~/chrome-debug-profile &

# Linux
google-chrome --remote-debugging-port=9222 --user-data-dir=~/chrome-debug-profile &
```

### 4. 验证连接

```bash
mcporter call chrome-devtools list_pages
```

## 常用工具

### 页面操作

| 工具 | 说明 | 示例 |
|------|------|------|
| `navigate_page` | 导航到 URL | `mcporter call chrome-devtools.navigate_page url="https://example.com"` |
| `new_page` | 打开新标签页 | `mcporter call chrome-devtools.new_page url="https://example.com"` |
| `list_pages` | 列出所有页面 | `mcporter call chrome-devtools.list_pages` |
| `select_page` | 选择页面 | `mcporter call chrome-devtools.select_page pageId=1` |

### 元素操作

| 工具 | 说明 | 示例 |
|------|------|------|
| `take_snapshot` | 获取页面快照 | `mcporter call chrome-devtools.take_snapshot` |
| `click` | 点击元素 | `mcporter call chrome-devtools.click uid="1_13"` |
| `fill` | 填写输入框 | `mcporter call chrome-devtools.fill uid="1_33" value="0.01"` |
| `hover` | 悬停元素 | `mcporter call chrome-devtools.hover uid="1_13"` |
| `press_key` | 按键 | `mcporter call chrome-devtools.press_key key="Enter"` |

### 截图和脚本

| 工具 | 说明 | 示例 |
|------|------|------|
| `take_screenshot` | 截图 | `mcporter call chrome-devtools.take_screenshot filePath="screenshot.png"` |
| `evaluate_script` | 执行 JS | `mcporter call chrome-devtools.evaluate_script function="() => document.title"` |

## 工作流程示例

### 1. 导航并截图

```bash
# 导航到网页
mcporter call chrome-devtools.navigate_page url="https://app.fuel.network/bridge"

# 等待加载
mcporter call chrome-devtools.wait_for text='["Bridge"]'

# 获取快照
mcporter call chrome-devtools.take_snapshot > snapshot.txt

# 截图
mcporter call chrome-devtools.take_screenshot filePath="fuel-bridge.png"
```

### 2. 自动填写表单

```bash
# 获取快照找到元素 uid
mcporter call chrome-devtools.take_snapshot

# 填写金额
mcporter call chrome-devtools.fill uid="amount-input" value="0.01"

# 点击按钮
mcporter call chrome-devtools.click uid="submit-button"
```

### 3. 连接 MetaMask 钱包

```bash
# 导航到 DApp
mcporter call chrome-devtools.navigate_page url="https://app.uniswap.org"

# 获取快照
mcporter call chrome-devtools.take_snapshot

# 点击 Connect Wallet
mcporter call chrome-devtools.click uid="connect-wallet-button"

# 等待 MetaMask 弹窗（需要处理扩展页面）
# 注意：MetaMask 扩展页面需要单独选择
mcporter call chrome-devtools.list_pages

# 选择 MetaMask 页面
mcporter call chrome-devtools.select_page pageId=2

# 在 MetaMask 中点击连接
mcporter call chrome-devtools.take_snapshot
mcporter call chrome-devtools.click uid="next-button"
mcporter call chrome-devtools.click uid="connect-button"
```

## 注意事项

### Chrome 调试端口

- 默认端口：`9222`
- 必须使用 `--user-data-dir` 指定独立的用户数据目录
- 不能同时打开多个带调试端口的 Chrome 实例

### 元素 UID

- 每次页面更新后，元素 UID 可能变化
- 操作前必须先调用 `take_snapshot` 获取最新的 UID

### MetaMask 交互

- MetaMask 弹窗是独立的扩展页面
- 需要用 `list_pages` 找到 MetaMask 页面
- 用 `select_page` 切换到 MetaMask 页面操作

## 故障排查

### 端口无法连接

```bash
# 检查端口是否监听
netstat -an | grep 9222

# 检查 Chrome 进程
ps aux | grep chrome
```

### MCP 连接失败

```bash
# 重启 mcporter daemon
mcporter restart

# 查看 MCP 状态
mcporter list
```

### 页面操作失败

- 确保使用最新的 snapshot UID
- 增加等待时间：`mcporter call chrome-devtools.wait_for text='["target"]' timeout=30000`

## 配置文件

完整的 mcporter 配置示例：

```json
{
  "mcpServers": {
    "chrome-devtools": {
      "command": "npx",
      "args": ["-y", "chrome-devtools-mcp@latest"]
    },
    "chrome-devtools-autoconnect": {
      "command": "npx",
      "args": ["-y", "chrome-devtools-mcp@latest", "--autoConnect"]
    },
    "chrome-devtools-existing": {
      "command": "npx",
      "args": ["-y", "chrome-devtools-mcp@latest", "--browser-url=http://127.0.0.1:9222"]
    }
  }
}
```

## 安全提示

1. 不要在公共网络上暴露调试端口
2. 自动化操作前确认目标网站的安全性
3. 涉及资金的操作需要人工确认
4. 不要在自动化脚本中硬编码敏感信息

## 参考资料

- [Chrome DevTools Protocol](https://chromedevtools.github.io/devtools-protocol/)
- [chrome-devtools-mcp GitHub](https://github.com/modelcontextprotocol/servers/tree/main/src/chrome-devtools-mcp)
- [MCP Specification](https://spec.modelcontextprotocol.io/)
