# HOI4 Modding Source-First Skill

> 写 HOI4 Mod 别瞎猜语法 —— 先翻本体源码，再动手。

一个面向《钢铁雄心 IV》模组开发的 Codex Skill。无论你要做事件链、国策树、决议、角色、科技、装备还是 GUI，它都会先从本机安装的游戏本体（vanilla）中找到对应写法，再帮你落地实现，杜绝"写了半天进游戏全报错"的窘境。

## 核心理念

1. **源码优先** — 不确定的语法，不猜，先从 vanilla 里找可对照的官方脚本。
2. **模板驱动** — 内置事件、国策、决议、角色等常用模板，拿来即用。
3. **来源分级** — 本体文件 > 官方文档 > 社区资源，遇到冲突以本体为准。

## 仓库结构

```text
skills/
  hoi4-modding-source-first/
    SKILL.md              # Skill 入口与工作流定义
    agents/openai.yaml    # Agent 配置
    scripts/              # 自动检测路径、检索本体源码等脚本
    references/           # 修正器速查、模板、来源分级等参考文档
```

## Codex 安装

目前由于 OpenAI 政策调整，Codex 限时免费且全模型开放，不用担心 vibe 一会就出现超长账单，可以放开了薅。

```bash
npm install -g @openai/codex
```

运行以上命令安装 Codex，然后在终端中输入 `codex` 打开项目即可。

## 配置 Codex

> 以下以 Windows PowerShell 为例，macOS / Linux 用户请自行替换对应命令。

**1. 登录**

现在登录 Codex 不再需要 API Key，直接前往 [openai.com](https://openai.com) 注册一个新账号，然后在终端执行：

```powershell
codex login
```

按提示在浏览器中完成 OAuth 授权即可，整个过程无需手动填写任何密钥。

**2. 确认 Codex Home 目录**

- 默认路径：`%USERPROFILE%\.codex`
- Skill 存放位置：`%USERPROFILE%\.codex\skills`

如果使用了自定义 `CODEX_HOME`，后续步骤中的路径请自行替换。

## 安装本 Skill

### 方式 A：手动复制（简单粗暴）

```powershell
# 1. 克隆仓库
git clone https://github.com/seniorous/hoi-mod-skill.git

# 2. 复制到 Codex skills 目录
Copy-Item -Recurse -Force `
  .\hoi-mod-skill\skills\hoi4-modding-source-first `
  "$env:USERPROFILE\.codex\skills\hoi4-modding-source-first"

# 3. 重启 Codex 生效
```

### 方式 B：使用内置 skill-installer

若你的环境已包含 `.system/skill-installer`，可以一行搞定：

```powershell
python "$env:USERPROFILE\.codex\skills\.system\skill-installer\scripts\install-skill-from-github.py" `
  --repo seniorous/hoi-mod-skill `
  --path skills/hoi4-modding-source-first
```

安装后同样需要重启 Codex。

## 使用方法

安装完成后，当你在 Codex 中提到 HOI4 模组开发相关内容时，Skill 会自动激活。覆盖的方向包括：

- 事件、国策树、决议链、角色与顾问
- 科技、装备、AI 行为
- 地图、GUI、本地化
- 调试排错、error.log 分析

### 试试这些提示词

```text
给我做一个 HOI4 决议链：先用 vanilla 示例对照，再写可直接放进 mod 的文件。
```

```text
我需要新增一个国家角色和顾问，请先查本体 common/characters 与 history/countries 的对应写法。
```

```text
帮我改一个 scripted_gui，并确保 ai_enabled / dirty 逻辑与 vanilla 一致。
```

## Skill 能力一览

| 能力 | 说明 |
|------|------|
| 路径自动检测 | 自动定位本机 HOI4 安装位置 |
| 源码检索 | 快速在本体中搜索匹配的脚本片段 |
| 精炼模板 | 事件 / 国策 / 决议 / 角色 / 装备 / on_actions / GUI 等即用模板 |
| 来源分级 | 本体 > 官方文档 > 社区，避免被过时信息误导 |
| 深度研究摘要 | 内置整理后的高频知识点与分类链接 |

## 维护与更新

每次修改 Skill 内容后，建议跑一下校验：

```powershell
python "$env:USERPROFILE\.codex\skills\.system\skill-creator\scripts\quick_validate.py" `
  "$env:USERPROFILE\.codex\skills\hoi4-modding-source-first"
```

如果改动了 `SKILL.md` 的描述字段，记得同步检查 `agents/openai.yaml` 是否一致。
