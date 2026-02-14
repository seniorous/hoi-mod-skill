# HOI4 Modding Source-First Skill

这是一个面向《Hearts of Iron IV》模组开发的 Codex Skill，核心原则是：

- 先查本机游戏本体源码（vanilla）再实现。
- 遇到不确定语法，不猜测，先找可对照的官方脚本。
- 按可复用流程实现事件、国策、决议、角色、地图、GUI、AI、装备与科技改动。

## 仓库结构

```text
skills/
  hoi4-modding-source-first/
    SKILL.md
    agents/openai.yaml
    scripts/
    references/
```

## 1. 部署 Codex（CLI）

> 以下以 Windows PowerShell 为例。

1. 安装并确认 Codex CLI 可用。

```powershell
codex --version
```

2. 登录 Codex（推荐 API Key 方式）。

```powershell
$env:OPENAI_API_KEY = "<YOUR_API_KEY>"
$env:OPENAI_API_KEY | codex login --with-api-key
codex login status
```

3. 确认 Codex Home。

- 默认：`%USERPROFILE%\\.codex`
- Skill 目录：`%USERPROFILE%\\.codex\\skills`

如果你使用自定义 `CODEX_HOME`，将下文中的路径替换为你的实际目录。

## 2. 安装本 Skill

### 方式 A：手动复制（最直接）

1. 克隆本仓库：

```powershell
git clone https://github.com/seniorous/hoi-mod-skill.git
```

2. 将 skill 目录复制到 Codex skills 目录：

```powershell
Copy-Item -Recurse -Force \
  .\hoi-mod-skill\skills\hoi4-modding-source-first \
  "$env:USERPROFILE\\.codex\\skills\\hoi4-modding-source-first"
```

3. 重启 Codex。

### 方式 B：使用 Codex 内置 skill-installer

如果你的环境已包含 `.system/skill-installer`，可直接安装：

```powershell
python "$env:USERPROFILE\\.codex\\skills\\.system\\skill-installer\\scripts\\install-skill-from-github.py" \
  --repo seniorous/hoi-mod-skill \
  --path skills/hoi4-modding-source-first
```

安装后重启 Codex。

## 3. 使用 Skill

该 skill 的触发方向：

- HOI4 / Hearts of Iron IV 模组开发
- 事件、国策、决议、角色、科技、装备、AI、地图、GUI、本地化
- 调试与日志清理、源码对照实现

示例提示词：

```text
给我做一个 HOI4 决议链：先用 vanilla 示例对照，再写可直接放进 mod 的文件。
```

```text
我需要新增一个国家角色和顾问，请先查本体 common/characters 与 history/countries 的对应写法。
```

```text
帮我改一个 scripted_gui，并确保 ai_enabled / dirty 逻辑与 vanilla 一致。
```

## 4. Skill 主要能力

- 自动定位本机 HOI4 安装路径
- 快速检索本体源码并返回匹配片段
- 内置精炼模板（事件/国策/决议/角色/装备/on_actions/GUI）
- 内置来源分级策略（本体 > 官方文档 > 社区）
- 内置深度研究摘要与链接分类

## 5. 维护与更新

建议每次更新后执行：

```powershell
python "$env:USERPROFILE\\.codex\\skills\\.system\\skill-creator\\scripts\\quick_validate.py" \
  "$env:USERPROFILE\\.codex\\skills\\hoi4-modding-source-first"
```

如果你更新了 `SKILL.md`，建议同步检查 `agents/openai.yaml` 是否与描述一致。
