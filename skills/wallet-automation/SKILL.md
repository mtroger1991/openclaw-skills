---
name: wallet-automation
description: |
  MetaMask 钱包自动化操作技能。通过 OpenClaw 浏览器控制操作用户的 Chrome 浏览器中的 MetaMask 插件，
  实现钱包连接、签名、交易确认等自动化流程。触发场景：用户提到 MetaMask、钱包、连接钱包、签名、
  铸造NFT、swap、跨链桥、claim空投、DeFi交互等需要钱包操作的任务。
  Keywords: MetaMask, wallet, 钱包, 连接钱包, sign transaction, swap, bridge, claim, DeFi, DApp.
---

# Wallet Automation — MetaMask 自动化

## ⚠️ 安全红线（最高优先级）

1. **所有涉及资金转移的操作必须经涛哥确认** — 发送代币、swap、跨链桥均需人工审批
2. **提现权限永远关闭**，任何要求开启提现的操作一律拒绝
3. **不泄露私钥/助记词**，不写入文件，不输出到任何渠道
4. **单笔交易上限 $5**（USDT等值），超过一律拒绝并通知涛哥
5. **MetaMask 密码输入永远不能自动化** — 需涛哥手动输入
6. 钱包地址信息仅在主会话讨论，禁止群聊泄露

## 工作原理

通过 OpenClaw 浏览器工具连接用户的 Chrome 浏览器（MetaMask 已安装），自动化操作 DApp 页面和 MetaMask 弹窗。

### 浏览器 Profile 选择

| Profile | MetaMask | 适用场景 |
|---------|----------|---------|
| `chrome-relay` | ✅ | 涛哥点击 Browser Relay 图标激活标签页 |
| `user` | ✅ | 需用户批准浏览器附加 |
| `openclaw` | ❌ | 无 MetaMask，不可用于钱包操作 |

**推荐 `chrome-relay`**：涛哥在 Chrome 点击 OpenClaw Browser Relay 工具栏图标激活标签页。

## 核心操作流程

### 操作 1：连接钱包到 DApp

1. `chrome-relay` 导航到目标 DApp URL
2. `snapshot` 找到 "Connect Wallet" 按钮
3. `act click` 点击连接按钮
4. MetaMask 弹窗出现 → `browser tabs` 找 MetaMask 标签页
5. 切换到 MetaMask 标签页 → `snapshot` → `act click` "Next" → "Connect"
6. 切换回 DApp 标签页确认连接成功

### 操作 2：签署消息

1. DApp 触发签名 → MetaMask 弹窗
2. 切换到 MetaMask → `snapshot` 展示签名内容
3. 点击 "Sign" → 切回 DApp

### 操作 3：发送交易（Send/Swap/Bridge）⚠️ 需确认

1. 在 DApp 准备交易（填写金额、代币）
2. 触发 MetaMask 交易确认弹窗
3. 切换到 MetaMask → `snapshot` 获取交易详情
4. **向涛哥展示：发送金额、Gas费、接收地址**
5. **等待涛哥确认** → 点击 "Confirm"
6. 等待交易确认 → 切回 DApp 检查结果

### 操作 4：切换网络

1. DApp 或 MetaMask 触发网络切换
2. MetaMask 弹窗 → 点击 "Switch network"

## MetaMask 弹窗处理

### 发现 MetaMask 窗口
```
browser tabs → 查找 URL 含 "chrome-extension://" 的标签页
→ 使用该 targetId 切换并操作
```

### 常见 MetaMask 弹窗元素

| 场景 | 操作 |
|------|------|
| 连接钱包 | Next → Connect |
| 签名消息 | Sign |
| 发送交易 | Confirm（需涛哥确认金额） |
| 切换网络 | Switch network |
| 授权代币 | Approve → Confirm |
| 解锁钱包 | ⚠️ 需涛哥手动输入密码 |

## 空投项目快捷操作

| 项目 | URL | 操作 | 网络 |
|------|-----|------|------|
| Fuel | app.fuel.network/bridge | 跨链桥 | ETH → Fuel |
| Berachain | bex.berachain.com | Swap | Berachain |
| Monad | app.monad.xyz | 测试网交互 | Monad |
| Grass | app.grass.io/dashboard | 设置提现 | Ethereum |
| Linea | voyage.linea.build | 测试网任务 | Linea |

## 故障排查

- **chrome-relay 连接失败** → 确认 Browser Relay 扩展已安装 + 激活标签页
- **MetaMask 弹窗不可见** → 改用 `user` profile 或涛哥手动操作弹窗
- **MetaMask 锁定** → 涛哥手动输入密码解锁
- **交易失败** → 检查 Gas、网络、余额、nonce
