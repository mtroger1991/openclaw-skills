# Chrome DevTools MCP 工具参考

## 页面管理工具

### list_pages
列出所有打开的页面。

```bash
mcporter call chrome-devtools.list_pages
```

返回示例：
```
## Pages
1: https://example.com [selected]
2: https://google.com
```

### select_page
选择一个页面作为后续操作的目标。

```bash
mcporter call chrome-devtools.select_page pageId=2
```

参数：
- `pageId` (必需): 页面 ID，从 list_pages 获取
- `bringToFront` (可选): 是否将页面带到前台，默认 true

### new_page
打开新标签页。

```bash
mcporter call chrome-devtools.new_page url="https://example.com"
```

参数：
- `url` (必需): 要打开的 URL
- `background` (可选): 是否在后台打开，默认 false
- `isolatedContext` (可选): 隔离上下文名称

### close_page
关闭指定页面。

```bash
mcporter call chrome-devtools.close_page pageId=2
```

### navigate_page
导航页面。

```bash
# 导航到 URL
mcporter call chrome-devtools.navigate_page url="https://example.com"

# 后退
mcporter call chrome-devtools.navigate_page type="back"

# 前进
mcporter call chrome-devtools.navigate_page type="forward"

# 刷新
mcporter call chrome-devtools.navigate_page type="reload"
```

参数：
- `type` (可选): url | back | forward | reload，默认 url
- `url` (可选): 目标 URL（type=url 时必需）
- `ignoreCache` (可选): 是否忽略缓存
- `timeout` (可选): 超时时间（毫秒）

---

## 元素操作工具

### take_snapshot
获取页面快照，包含所有可交互元素及其 UID。

```bash
mcporter call chrome-devtools.take_snapshot
```

参数：
- `verbose` (可选): 是否包含完整信息
- `filePath` (可选): 保存路径

返回示例：
```
uid=1_0 RootWebArea "Page Title"
  uid=1_1 button "Click Me"
  uid=1_2 textbox "Enter text"
  uid=1_3 link "Learn More" url="https://example.com"
```

### click
点击元素。

```bash
mcporter call chrome-devtools.click uid="1_1"
```

参数：
- `uid` (必需): 元素 UID
- `dblClick` (可选): 是否双击
- `includeSnapshot` (可选): 是否返回新快照

### fill
填写表单元素。

```bash
mcporter call chrome-devtools.fill uid="1_2" value="Hello World"
```

参数：
- `uid` (必需): 输入框元素 UID
- `value` (必需): 要填写的值
- `includeSnapshot` (可选): 是否返回新快照

### fill_form
批量填写表单。

```bash
mcporter call chrome-devtools.fill_form elements='["uid1:value1", "uid2:value2"]'
```

### hover
悬停在元素上。

```bash
mcporter call chrome-devtools.hover uid="1_3"
```

### press_key
按键或组合键。

```bash
mcporter call chrome-devtools.press_key key="Enter"
mcporter call chrome-devtools.press_key key="Control+A"
mcporter call chrome-devtools.press_key key="Control+Shift+R"
```

### type_text
在已聚焦的输入框中输入文本。

```bash
mcporter call chrome-devtools.type_text text="Hello" submitKey="Enter"
```

### drag
拖拽元素。

```bash
mcporter call chrome-devtools.drag from_uid="1_5" to_uid="1_10"
```

---

## 等待和同步

### wait_for
等待文本出现在页面上。

```bash
mcporter call chrome-devtools.wait_for text='["Loading", "Complete"]' timeout=30000
```

参数：
- `text` (必需): 等待的文本列表（任一出现即可）
- `timeout` (可选): 超时时间（毫秒）

---

## 截图和媒体

### take_screenshot
截取页面截图。

```bash
mcporter call chrome-devtools.take_screenshot filePath="screenshot.png"
```

参数：
- `format` (可选): png | jpeg | webp，默认 png
- `quality` (可选): JPEG/WebP 质量 (0-100)
- `uid` (可选): 只截取指定元素
- `fullPage` (可选): 是否截取完整页面
- `filePath` (可选): 保存路径

---

## JavaScript 执行

### evaluate_script
在页面中执行 JavaScript。

```bash
# 获取页面标题
mcporter call chrome-devtools.evaluate_script function='() => document.title'

# 异步操作
mcporter call chrome-devtools.evaluate_script function='async () => { return await fetch("https://api.example.com").then(r => r.json()) }'

# 带参数
mcporter call chrome-devtools.evaluate_script function='(el) => el.innerText' args='["document.querySelector(\".title\")"]'
```

---

## 网络和控制台

### list_network_requests
列出网络请求。

```bash
mcporter call chrome-devtools.list_network_requests resourceTypes='["xhr", "fetch"]'
```

### get_network_request
获取网络请求详情。

```bash
mcporter call chrome-devtools.get_network_request reqid=1
```

### list_console_messages
列出控制台消息。

```bash
mcporter call chrome-devtools.list_console_messages types='["error", "warn"]'
```

### get_console_message
获取控制台消息详情。

```bash
mcporter call chrome-devtools.get_console_message msgid=1
```

---

## 性能分析

### performance_start_trace
开始性能追踪。

```bash
mcporter call chrome-devtools.performance_start_trace reload=true autoStop=true
```

### performance_stop_trace
停止性能追踪。

```bash
mcporter call chrome-devtools.performance_stop_trace filePath="trace.json"
```

### lighthouse_audit
运行 Lighthouse 审计。

```bash
mcporter call chrome-devtools.lighthouse_audit mode="navigation" device="desktop"
```

---

## 其他工具

### handle_dialog
处理浏览器对话框（alert/confirm/prompt）。

```bash
mcporter call chrome-devtools.handle_dialog action="accept" promptText="OK"
```

### upload_file
上传文件。

```bash
mcporter call chrome-devtools.upload_file uid="1_5" filePath="/path/to/file.txt"
```

### resize_page
调整页面大小。

```bash
mcporter call chrome-devtools.resize_page width=1920 height=1080
```

### emulate
模拟设备/网络环境。

```bash
mcporter call chrome-devtools.emulate networkConditions="Slow 3G" colorScheme="dark"
```

### take_memory_snapshot
获取内存快照。

```bash
mcporter call chrome-devtools.take_memory_snapshot filePath="heap.heapsnapshot"
```
