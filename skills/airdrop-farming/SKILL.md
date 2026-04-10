---
name: airdrop-farming
description: |
  加密货币空投自动化技能。自动发现、注册、交互空投项目，追踪项目状态和收益。
  触发场景：用户提到空投、薅羊毛、免费代币、测试网、主网交互等。
  Keywords: airdrop, 空投, 薅羊毛, testnet, mainnet, claim, free token, 交互.
---

# Airdrop Farming Skill - 空投自动化

## 概述

自动化空投发现、注册、交互和追踪流程，最大化零成本收益。

## 核心能力

1. **项目发现** - 自动扫描空投聚合网站
2. **项目评估** - VC背景、融资额、社区热度评分
3. **自动注册** - 邮箱注册、社交媒体关注
4. **任务执行** - 测试网交互、跨链桥、Swap
5. **收益追踪** - 积分、代币、提现状态

## 项目评分标准

| 因素 | 权重 | 评分 |
|------|------|------|
| VC背景 | 40% | top=80, mid=60, low=40 |
| 融资额 | 30% | >$10M=80, $1-10M=60, <$1M=40 |
| 历史收益 | 30% | high=80, medium=60, low=40 |

**最终分数 = VC × 0.4 + 融资 × 0.3 + 历史 × 0.3**

## 项目状态分类

| 状态 | 说明 | 操作 |
|------|------|------|
| `active` | 正在赚取收益 | 持续运行 |
| `registered` | 已注册待操作 | 需完成交互 |
| `in_progress` | 交互中 | 等待完成 |
| `new` | 新发现 | 需评估注册 |
| `dead` | 项目终止 | 放弃 |
| `stalled` | 卡住 | 需手动介入 |

## 当前活跃项目

### 带宽共享（被动收益）

| 平台 | 状态 | 日收益 | 提现门槛 |
|------|------|--------|----------|
| Grass | ✅ active | 2700+ 积分 | 累计 13.76K |
| EarnApp | ✅ active | ~$0.03 | $2.04/$5 |

### 测试网项目

| 项目 | 评分 | 状态 | 操作需求 |
|------|------|------|----------|
| Fuel | 80 | registered | 需钱包跨链 |
| Berachain | 80 | registered | 需钱包Swap |
| Monad | 80 | registered | 需测试网交互 |
| GenLayer | 73 | new | 需钱包部署 |
| OmenX | 72 | new | 需钱包交易 |

## 工作流程

### 1. 项目发现

```bash
# 扫描空投聚合网站
- airdrops.io/latest/
- coinairdrop.org/
- cryptorank.io/airdrops/
```

### 2. 项目评估

```
1. 检查 VC 背景（a16z, Paradigm, Polychain 等）
2. 查询融资额（Crunchbase, Messari）
3. 评估参与成本（Gas、时间、资金）
4. 计算风险收益比
```

### 3. 项目注册

```
优先级：
1. 零成本邮箱注册 → 自动执行
2. 需要钱包但无Gas → 等钱包自动化
3. 需要资金 → 涛哥确认后执行
```

### 4. 日常维护

```
- 检查 Grass/EarnApp 运行状态
- 监控项目更新和任务
- 发现新机会立即通知
```

## 安全规则

1. **零成本优先** - 优先参与零 Gas 费项目
2. **小额测试** - 新项目先小额测试
3. **分散风险** - 不把所有资金投入单一项目
4. **隐私保护** - 使用专用邮箱，不泄露主邮箱

## 数据存储

项目状态存储在 `E:\Airdrop-Farming\state.json`

```json
{
  "projects": {
    "ProjectName": {
      "status": "active",
      "score": 80,
      "stage": "testnet",
      "chain": "Ethereum",
      "actions_completed": [],
      "notes": "..."
    }
  }
}
```

## 日常任务

### 每日中午12点

1. 检查邮箱 - 空投通知、领币邀请
2. 监控已注册项目 - 新任务/机会
3. 寻找新项目 - 零成本机会
4. 更新 state.json

### 每周

1. 汇总收益
2. 评估项目进展
3. 调整优先级

## 参考资源

- [airdrops.io](https://airdrops.io) - 空投聚合
- [coinairdrop.org](https://coinairdrop.org) - 中文空投
- [defillama.com](https://defillama.com) - DeFi 数据
- [l2beat.com](https://l2beat.com) - L2 安全评级
