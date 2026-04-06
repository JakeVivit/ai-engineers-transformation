$ErrorActionPreference = "Stop"

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$root = Resolve-Path (Join-Path $scriptDir "..")

$dirs = @(
  "docs",
  "docs\superpowers",
  "docs\superpowers\specs",
  "docs\superpowers\plans",
  "memory",
  "memory\session-notes",
  "skills",
  "skills\ai-solution-design",
  "skills\ai-engineer-foundation",
  "skills\ai-app-and-agent",
  "skills\data-and-evaluation",
  "skills\model-tuning-local-llm",
  "skills\ai-system-optimization",
  "skills\offer-ready-execution",
  "curriculum",
  "setup",
  "sprints",
  "scripts"
)

foreach ($dir in $dirs) {
  $target = Join-Path $root $dir
  New-Item -ItemType Directory -Force -Path $target | Out-Null
}

$readme = @'
# AI 工程师成长系统

这是一个面向 AI 开发工程师转型的长期学习仓库。

## 当前目标

- 在 5-6 个月内完成向通用型 AI 开发工程师的转型
- 聚焦互联网业务中的运营与增长场景
- 主打智能工作流与决策辅助系统
- 在低预算条件下建立可交付、可面试、可公开展示的 AI 工程能力

## 仓库模块

- `docs/`：设计文档、计划文档
- `memory/`：长期记忆、学习笔记、阶段总结
- `skills/`：本地能力技能包
- `curriculum/`：阶段路线与周计划
- `setup/`：工具、环境、技能安装说明
- `sprints/`：每周冲刺与阶段执行记录
'@

$gitignore = @"
.venv/
__pycache__/
.pytest_cache/
.mypy_cache/
node_modules/
dist/
build/
coverage/
.idea/
.vscode/
Thumbs.db
.DS_Store
*.log
"@

$docsReadme = @'
# 文档总览

## superpowers

- `specs/`：设计稿与需求定义
- `plans/`：实施计划与执行拆解

## 使用方式

1. 先阅读设计文档
2. 再阅读实施计划
3. 学习过程中把阶段结果同步更新到 `memory/`
4. 每周冲刺结果沉淀到 `sprints/`
'@

Set-Content -Path (Join-Path $root "README.md") -Value $readme -Encoding UTF8
Set-Content -Path (Join-Path $root ".gitignore") -Value $gitignore -Encoding UTF8
Set-Content -Path (Join-Path $root "docs\README.md") -Value $docsReadme -Encoding UTF8
