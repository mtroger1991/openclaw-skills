# DApp 自动化示例

## 1. Fuel Bridge 跨链

```bash
# 导航到 Fuel Bridge
mcporter call chrome-devtools.navigate_page url="https://app.fuel.network/bridge"

# 等待页面加载
mcporter call chrome-devtools.wait_for text='["Bridge"]'

# 获取快照
mcporter call chrome-devtools.take_snapshot

# 同意条款
mcporter call chrome-devtools.click uid="terms-checkbox"

# 点击连接钱包
mcporter call chrome-devtools.click uid="connect-wallet-button"

# 列出页面（包括 MetaMask）
mcporter call chrome-devtools.list_pages

# 选择 MetaMask 页面
mcporter call chrome-devtools.select_page pageId=2

# 在 MetaMask 中点击 Next
mcporter call chrome-devtools.take_snapshot
mcporter call chrome-devtools.click uid="next-button"
mcporter call chrome-devtools.click uid="connect-button"

# 返回 DApp 页面
mcporter call chrome-devtools.select_page pageId=1

# 填写金额
mcporter call chrome-devtools.take_snapshot
mcporter call chrome-devtools.fill uid="amount-input" value="0.01"

# 确认交易
mcporter call chrome-devtools.click uid="deposit-button"
```

## 2. Uniswap Swap

```bash
# 导航到 Uniswap
mcporter call chrome-devtools.navigate_page url="https://app.uniswap.org"

# 连接钱包
mcporter call chrome-devtools.take_snapshot
mcporter call chrome-devtools.click uid="connect-wallet"

# 选择代币
mcporter call chrome-devtools.click uid="token-selector"
mcporter call chrome-devtools.fill uid="token-search" value="ETH"
mcporter call chrome-devtools.click uid="ETH-option"

# 输入金额
mcporter call chrome-devtools.fill uid="input-amount" value="0.1"

# 执行 Swap
mcporter call chrome-devtools.click uid="swap-button"
mcporter call chrome-devtools.click uid="confirm-swap"

# 在 MetaMask 确认
mcporter call chrome-devtools.list_pages
mcporter call chrome-devtools.select_page pageId=2
mcporter call chrome-devtools.click uid="confirm-button"
```

## 3. 网页表单自动填写

```bash
# 导航到网页
mcporter call chrome-devtools.navigate_page url="https://example.com/form"

# 获取快照
mcporter call chrome-devtools.take_snapshot

# 填写表单
mcporter call chrome-devtools.fill uid="name-input" value="John Doe"
mcporter call chrome-devtools.fill uid="email-input" value="john@example.com"
mcporter call chrome-devtools.fill uid="phone-input" value="1234567890"

# 提交
mcporter call chrome-devtools.click uid="submit-button"
```

## 4. 数据抓取

```bash
# 导航到目标页面
mcporter call chrome-devtools.navigate_page url="https://example.com/products"

# 执行 JavaScript 抓取数据
mcporter call chrome-devtools.evaluate_script function='() => {
  const products = Array.from(document.querySelectorAll(".product"));
  return products.map(p => ({
    name: p.querySelector(".name").innerText,
    price: p.querySelector(".price").innerText,
    link: p.querySelector("a").href
  }));
}'

# 结果会以 JSON 格式返回
```

## 5. 批量操作

```powershell
# PowerShell 批量脚本示例

$urls = @(
    "https://site1.com",
    "https://site2.com",
    "https://site3.com"
)

foreach ($url in $urls) {
    Write-Host "Processing $url..."
    
    # 导航
    mcporter call chrome-devtools.navigate_page url="$url"
    
    # 截图
    $filename = $url -replace 'https?://', '' -replace '/', '_'
    mcporter call chrome-devtools.take_screenshot filePath="screenshots/$filename.png"
    
    # 获取标题
    mcporter call chrome-devtools.evaluate_script function='() => document.title'
}
```

## 6. MetaMask 钱包自动化

```bash
# 添加网络
mcporter call chrome-devtools.navigate_page url="https://chainlist.org/chain/1"
mcporter call chrome-devtools.take_snapshot
mcporter call chrome-devtools.click uid="add-to-metamask"

# 切换到 MetaMask
mcporter call chrome-devtools.list_pages
mcporter call chrome-devtools.select_page pageId=2
mcporter call chrome-devtools.click uid="approve-button"

# 签名消息
mcporter call chrome-devtools.take_snapshot
mcporter call chrome-devtools.click uid="sign-button"
```

## 注意事项

1. **元素 UID 会变化** - 每次页面更新后需要重新获取快照
2. **MetaMask 需要单独处理** - 它是独立的扩展页面
3. **等待加载** - 使用 `wait_for` 确保页面加载完成
4. **超时设置** - 复杂操作需要增加超时时间
