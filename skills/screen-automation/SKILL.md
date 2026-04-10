---
name: screen-automation
description: 屏幕自动化技能。可以截图、OCR识别文字、模拟鼠标键盘操作。用于自动化操作涛哥电脑上的任何应用程序。
timeout_seconds: 120
---

# Screen Automation Skill

屏幕自动化控制工具，结合截图、AI识别和鼠标键盘操作实现全自动化。

## 核心能力

1. **截图** - 截取全屏或特定窗口的截图
2. **AI识图** - 使用 `read` 工具直接查看截图内容（推荐）
3. **鼠标操作** - 模拟点击、移动
4. **键盘操作** - 模拟键盘输入和按键
5. **窗口操作** - 激活、定位窗口

## 脚本位置

所有脚本在: `E:\Qclaw\resources\openclaw\config\skills\screen-automation\scripts\`

| 脚本 | 功能 | 用法 |
|------|------|------|
| `screen_ocr.py` | 截图+窗口信息 | `python screen_ocr.py screenshot <path>` |
| `screenshot.ps1` | PowerShell截图 | `powershell screenshot.ps1 -SavePath <path>` |
| `input.ps1` | 鼠标键盘操作 | `powershell input.ps1 -Action click -X 100 -Y 200` |
| `window.ps1` | 窗口列表 | `powershell window.ps1 -Action list` |
| `activate_window.ps1` | 通过PID激活窗口 | `powershell activate_window.ps1 -Pid <pid>` |

## 工作流程

### 标准截图+识别流程：

1. **截图**：
```bash
python "E:\Qclaw\resources\openclaw\config\skills\screen-automation\scripts\screen_ocr.py" screenshot "E:\Airdrop-Farming\screenshot.png"
```

2. **识图**（使用内置read工具）：
```
read file_path="E:\Airdrop-Farming\screenshot.png"
```

3. **根据识别结果操作**：
```bash
# 激活窗口并点击
powershell "E:\...\scripts\input.ps1" -Action click -X 500 -Y 300
```

### 鼠标键盘操作：

```bash
# 移动鼠标
powershell input.ps1 -Action move -X 100 -Y 200

# 点击
powershell input.ps1 -Action click -X 100 -Y 200

# 输入文字
powershell input.ps1 -Action type -Text "hello"

# 按键
powershell input.ps1 -Action key -Key "Enter"
```

## 注意事项

- 截图是全屏，如需截取特定窗口需先激活该窗口
- `read` 工具是识图的最佳方式，比OCR更准确
- 鼠标坐标是屏幕绝对坐标
- 操作前先截图确认当前屏幕状态
