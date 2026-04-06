# AI 工程师成长系统初始化实施计划

> **给 agentic workers：** 必需子技能：优先使用 `superpowers:subagent-driven-development`，或使用 `superpowers:executing-plans` 按任务逐步执行。本文使用 `- [ ]` 复选框跟踪进度。

**目标：** 把当前仓库初始化为一个可持续运行的 AI 工程师成长系统，先搭好长期记忆、技能体系、课程节奏、工具准备和第一阶段启动骨架。

**架构：** 先建设“学习系统基础设施”，包括仓库结构、长期记忆文件、本地 skills、阶段路线、环境准备与第一周冲刺文档；再在这个基础上持续开展每周 skill 学习、阶段项目和求职沉淀。所有文档与技能默认使用中文，保证仓库既能当学习操作系统，也能逐步沉淀为公开作品集素材。

**技术栈：** Markdown、PowerShell、Git、Codex skills、本地目录结构约定

---

## 一、目标文件结构

在定义任务前，先锁定初始化后的核心结构：

- `D:\zhangchong\ai-engineers-transformation\README.md`
- `D:\zhangchong\ai-engineers-transformation\.gitignore`
- `D:\zhangchong\ai-engineers-transformation\docs\README.md`
- `D:\zhangchong\ai-engineers-transformation\docs\superpowers\specs\2026-04-06-ai-engineer-growth-system-design.md`
- `D:\zhangchong\ai-engineers-transformation\docs\superpowers\plans\2026-04-06-ai-engineer-growth-system-bootstrap.md`
- `D:\zhangchong\ai-engineers-transformation\memory\README.md`
- `D:\zhangchong\ai-engineers-transformation\memory\学习者画像.md`
- `D:\zhangchong\ai-engineers-transformation\memory\学习路线图.md`
- `D:\zhangchong\ai-engineers-transformation\memory\进度看板.md`
- `D:\zhangchong\ai-engineers-transformation\memory\关键决策.md`
- `D:\zhangchong\ai-engineers-transformation\memory\项目复盘.md`
- `D:\zhangchong\ai-engineers-transformation\memory\session-notes\README.md`
- `D:\zhangchong\ai-engineers-transformation\memory\session-notes\session-note-template.md`
- `D:\zhangchong\ai-engineers-transformation\skills\README.md`
- `D:\zhangchong\ai-engineers-transformation\skills\ai-solution-design\SKILL.md`
- `D:\zhangchong\ai-engineers-transformation\skills\ai-engineer-foundation\SKILL.md`
- `D:\zhangchong\ai-engineers-transformation\skills\ai-app-and-agent\SKILL.md`
- `D:\zhangchong\ai-engineers-transformation\skills\data-and-evaluation\SKILL.md`
- `D:\zhangchong\ai-engineers-transformation\skills\model-tuning-local-llm\SKILL.md`
- `D:\zhangchong\ai-engineers-transformation\skills\ai-system-optimization\SKILL.md`
- `D:\zhangchong\ai-engineers-transformation\skills\offer-ready-execution\SKILL.md`
- `D:\zhangchong\ai-engineers-transformation\curriculum\README.md`
- `D:\zhangchong\ai-engineers-transformation\curriculum\阶段一-建立-ai-工程骨架.md`
- `D:\zhangchong\ai-engineers-transformation\curriculum\阶段二-中级-ai-工程实战.md`
- `D:\zhangchong\ai-engineers-transformation\curriculum\阶段三-高级差异化与求职转化.md`
- `D:\zhangchong\ai-engineers-transformation\curriculum\week-01-启动周.md`
- `D:\zhangchong\ai-engineers-transformation\setup\README.md`
- `D:\zhangchong\ai-engineers-transformation\setup\工具与环境检查清单.md`
- `D:\zhangchong\ai-engineers-transformation\setup\推荐-skills-与-tools.md`
- `D:\zhangchong\ai-engineers-transformation\setup\低预算本地模型路线.md`
- `D:\zhangchong\ai-engineers-transformation\sprints\2026-04-week-01.md`

## 二、执行原则

- 所有 `.md` 与本地 `SKILL.md` 文件必须使用中文。
- 学习系统优先服务“智能工作流 + 决策辅助 + 互联网运营/增长场景”的求职目标。
- 工程化只学到支撑 AI 岗位交付与面试表达所需的深度，不走传统后端重训练路线。
- 本地模型与微调保留，但按低预算可复现原则执行。
- 所有学习过程都要有长期记忆落点。

---

### 任务 1：初始化仓库基础结构

**文件：**
- 创建：`D:\zhangchong\ai-engineers-transformation\README.md`
- 创建：`D:\zhangchong\ai-engineers-transformation\.gitignore`
- 创建：`D:\zhangchong\ai-engineers-transformation\docs\README.md`
- 创建：`D:\zhangchong\ai-engineers-transformation\scripts\bootstrap-learning-repo.ps1`
- 测试：仓库根目录结构与文件存在性检查

- [ ] **步骤 1：编写仓库初始化脚本**

```powershell
@'
$ErrorActionPreference = "Stop"

$root = "D:\zhangchong\ai-engineers-transformation"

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
  New-Item -ItemType Directory -Force -Path (Join-Path $root $dir) | Out-Null
}

$readme = @"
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
"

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
"

$docsReadme = @"
# 文档总览

## superpowers

- `specs/`：设计稿与需求定义
- `plans/`：实施计划与执行拆解

## 使用方式

1. 先阅读设计文档
2. 再阅读实施计划
3. 学习过程中把阶段结果同步更新到 `memory/`
4. 每周冲刺结果沉淀到 `sprints/`
"

Set-Content -Path (Join-Path $root "README.md") -Value $readme -Encoding UTF8
Set-Content -Path (Join-Path $root ".gitignore") -Value $gitignore -Encoding UTF8
Set-Content -Path (Join-Path $root "docs\README.md") -Value $docsReadme -Encoding UTF8
'@ | Set-Content -Path "D:\zhangchong\ai-engineers-transformation\scripts\bootstrap-learning-repo.ps1" -Encoding UTF8
```

- [ ] **步骤 2：运行初始化脚本**

运行：`powershell -ExecutionPolicy Bypass -File D:\zhangchong\ai-engineers-transformation\scripts\bootstrap-learning-repo.ps1`  
预期：成功创建 `docs/`、`memory/`、`skills/`、`curriculum/`、`setup/`、`sprints/`、`scripts/` 等目录，以及 `README.md`、`.gitignore`、`docs/README.md`

- [ ] **步骤 3：检查脚本是否成功生成文件**

运行：`Get-ChildItem -Recurse D:\zhangchong\ai-engineers-transformation | Select-Object FullName`  
预期：输出包含 `README.md`、`.gitignore`、`docs\README.md` 与目标目录

- [ ] **步骤 4：初始化 Git 仓库**

运行：`git init D:\zhangchong\ai-engineers-transformation`  
预期：输出包含 `Initialized empty Git repository`

- [ ] **步骤 5：检查 Git 工作区状态**

运行：`git -C D:\zhangchong\ai-engineers-transformation status --short --branch`  
预期：输出包含 `## master` 或 `## main`，以及新创建文件的未跟踪状态

- [ ] **步骤 6：提交初始化结构**

运行：

```powershell
git -C D:\zhangchong\ai-engineers-transformation add README.md .gitignore docs\README.md scripts\bootstrap-learning-repo.ps1
git -C D:\zhangchong\ai-engineers-transformation commit -m "chore: initialize learning system repository structure"
```

预期：生成首个提交，提交信息为 `chore: initialize learning system repository structure`

---

### 任务 2：建立长期记忆系统

**文件：**
- 创建：`D:\zhangchong\ai-engineers-transformation\memory\README.md`
- 创建：`D:\zhangchong\ai-engineers-transformation\memory\学习者画像.md`
- 创建：`D:\zhangchong\ai-engineers-transformation\memory\学习路线图.md`
- 创建：`D:\zhangchong\ai-engineers-transformation\memory\进度看板.md`
- 创建：`D:\zhangchong\ai-engineers-transformation\memory\关键决策.md`
- 创建：`D:\zhangchong\ai-engineers-transformation\memory\项目复盘.md`
- 创建：`D:\zhangchong\ai-engineers-transformation\memory\session-notes\README.md`
- 创建：`D:\zhangchong\ai-engineers-transformation\memory\session-notes\session-note-template.md`
- 测试：长期记忆文件完整性与标题检查

- [ ] **步骤 1：编写长期记忆总说明**

```powershell
@'
# 长期记忆总览

这个目录用于记录整个 AI 工程师转型过程中的长期信息。

## 文件职责

- `学习者画像.md`：记录当前背景、目标岗位、约束、优势、短板
- `学习路线图.md`：记录阶段路线和当前所处阶段
- `进度看板.md`：记录每周推进情况、完成项、阻塞项、下一步
- `关键决策.md`：记录学习路线、项目方向、技术选择的重要决策
- `项目复盘.md`：记录项目完成后的复盘与经验
- `session-notes/`：记录每次学习会话的笔记

## 更新规则

1. 每次学习结束后更新一次 `进度看板.md`
2. 每完成一个阶段项目后更新一次 `项目复盘.md`
3. 路线发生变化时更新 `关键决策.md`
4. 每次会话都在 `session-notes/` 下增加一条记录
5. 所有记录统一使用中文
'@ | Set-Content -Path "D:\zhangchong\ai-engineers-transformation\memory\README.md" -Encoding UTF8
```

- [ ] **步骤 2：写入学习者画像**

```powershell
@'
# 学习者画像

## 背景

- 前端开发经验：10 年
- 当前 AI 水平：主要停留在 AI coding 使用层面
- 工程化情况：传统后端与 AI 工程化判断力都需要系统补齐
- 主语言路线：Python 主线

## 求职目标

- 时间窗口：5-6 个月内开始系统求职
- 区域：中国内地
- 岗位：通用型 AI 开发工程师
- 优先级：业务落地优先，但保留平台向岗位可能

## 作品集方向

- 业务场景：互联网业务
- 业务角色：运营 / 增长
- 项目类型：智能工作流 + 决策辅助

## 约束条件

- 每周投入：10-15 小时
- 预算：低预算
- 是否公开：愿意公开作品集

## 当前短板

- AI 系统理解偏弱
- 后端与服务化信心偏弱
- 缺少评测、优化、本地模型、面试表达的系统训练

## 当前优势

- 有长期前端工程经验
- 对产品交互与业务落地更容易形成直觉
- 愿意长期系统学习并持续沉淀
'@ | Set-Content -Path "D:\zhangchong\ai-engineers-transformation\memory\学习者画像.md" -Encoding UTF8
```

- [ ] **步骤 3：写入学习路线图**

```powershell
@'
# 学习路线图

## 阶段一：建立 AI 工程骨架

- 目标：完成 AI 工程基础认知搭建
- 核心模块：Python、服务化、Prompt、基础 RAG、Workflow、日志与部署
- 结果要求：能做出一个可讲清楚的业务型 AI 原型

## 阶段二：中级 AI 工程实战

- 目标：形成真实岗位要求下的 AI 系统设计与实现能力
- 核心模块：RAG、Agent、评测、可观测性、安全、成本、稳定性
- 结果要求：能完成中型项目并进行方案表达

## 阶段三：高级差异化与求职转化

- 目标：形成中高级差异化能力与求职战斗力
- 核心模块：本地模型、轻量微调、系统优化、项目包装、面试表达
- 结果要求：完成 2-3 个公开作品集项目并进入投递节奏
'@ | Set-Content -Path "D:\zhangchong\ai-engineers-transformation\memory\学习路线图.md" -Encoding UTF8
```

- [ ] **步骤 4：写入进度看板模板**

```powershell
@'
# 进度看板

## 当前阶段

- 当前阶段：阶段一
- 当前周次：Week 01
- 当前主题：学习系统初始化 + AI 工程骨架启动

## 本周完成

- [ ] 完成仓库初始化
- [ ] 完成长期记忆体系搭建
- [ ] 完成本地 skills 骨架
- [ ] 完成第一周学习计划

## 当前阻塞

- 暂无

## 下一步

- 完成 setup 清单
- 确定第一阶段项目题目
- 开始第一周 skill 学习与小任务
'@ | Set-Content -Path "D:\zhangchong\ai-engineers-transformation\memory\进度看板.md" -Encoding UTF8
```

- [ ] **步骤 5：写入关键决策与项目复盘模板**

```powershell
@'
# 关键决策

## 已确认决策

### 2026-04-06

- 主目标：5-6 个月内完成 AI 开发工程师求职转型
- 主语言：Python
- 学习方式：螺旋式混合驱动
- 作品集方向：互联网业务中的运营/增长场景
- 项目类型：智能工作流 + 决策辅助
- 资源约束：低预算优先
- 输出语言：所有文档与 skills 使用中文
'@ | Set-Content -Path "D:\zhangchong\ai-engineers-transformation\memory\关键决策.md" -Encoding UTF8

@'
# 项目复盘

## 使用方式

每完成一个阶段项目，新增一个复盘小节，记录：

- 项目目标
- 业务问题
- 技术方案
- 做对了什么
- 做错了什么
- 如果重做会怎么改
- 可用于简历和面试的表达句子
'@ | Set-Content -Path "D:\zhangchong\ai-engineers-transformation\memory\项目复盘.md" -Encoding UTF8
```

- [ ] **步骤 6：写入 session note 模板**

```powershell
@'
# Session Notes 说明

本目录按学习会话记录笔记，文件命名建议：

- `2026-04-06-session-01.md`
- `2026-04-08-session-02.md`

每次会话结束后新增一份记录。
'@ | Set-Content -Path "D:\zhangchong\ai-engineers-transformation\memory\session-notes\README.md" -Encoding UTF8

@'
# 学习会话模板

## 基本信息

- 日期：
- 会话编号：
- 学习时长：
- 当前阶段：
- 当前主题：

## 今天学了什么

- 

## 今天做了什么

- 

## 遇到的问题

- 

## 新的理解

- 

## 下一步行动

- 
'@ | Set-Content -Path "D:\zhangchong\ai-engineers-transformation\memory\session-notes\session-note-template.md" -Encoding UTF8
```

- [ ] **步骤 7：检查长期记忆文件标题是否齐全**

运行：`Select-String -Path D:\zhangchong\ai-engineers-transformation\memory\*.md -Pattern '^# '`  
预期：每个主文件都至少返回一个一级标题

- [ ] **步骤 8：提交长期记忆系统**

运行：

```powershell
git -C D:\zhangchong\ai-engineers-transformation add memory
git -C D:\zhangchong\ai-engineers-transformation commit -m "docs: add long-term memory system"
```

预期：生成提交 `docs: add long-term memory system`

---

### 任务 3：建立本地 skills 骨架

**文件：**
- 创建：`D:\zhangchong\ai-engineers-transformation\skills\README.md`
- 创建：`D:\zhangchong\ai-engineers-transformation\skills\ai-solution-design\SKILL.md`
- 创建：`D:\zhangchong\ai-engineers-transformation\skills\ai-engineer-foundation\SKILL.md`
- 创建：`D:\zhangchong\ai-engineers-transformation\skills\ai-app-and-agent\SKILL.md`
- 创建：`D:\zhangchong\ai-engineers-transformation\skills\data-and-evaluation\SKILL.md`
- 创建：`D:\zhangchong\ai-engineers-transformation\skills\model-tuning-local-llm\SKILL.md`
- 创建：`D:\zhangchong\ai-engineers-transformation\skills\ai-system-optimization\SKILL.md`
- 创建：`D:\zhangchong\ai-engineers-transformation\skills\offer-ready-execution\SKILL.md`
- 测试：skills 文件存在性与核心标题检查

- [ ] **步骤 1：编写 skills 总说明**

```powershell
@'
# 本地 Skills 总览

这些 skills 用于把 AI 工程师转型路线拆成可重复调用的能力包。

## 当前 skills

- `ai-solution-design`：把业务问题翻译成 AI 方案
- `ai-engineer-foundation`：补齐 AI 岗位所需工程基础
- `ai-app-and-agent`：构建 AI 应用、工作流与 Agent 能力
- `data-and-evaluation`：建立评测与迭代体系
- `model-tuning-local-llm`：建立本地模型与轻量微调能力
- `ai-system-optimization`：建立延迟、成本、吞吐与恢复优化能力
- `offer-ready-execution`：把能力转化成项目表达、简历和面试表现

## 使用规则

1. 每周至少聚焦一个 skill
2. 每次学习结束后补充对应 skill 的复盘要点
3. 阶段项目必须映射到至少 2 个以上 skills
'@ | Set-Content -Path "D:\zhangchong\ai-engineers-transformation\skills\README.md" -Encoding UTF8
```

- [ ] **步骤 2：写入 `ai-solution-design` skill**

```powershell
@'
# AI-Solution-Design

## 定位

训练“把业务问题拆成 AI 系统方案”的能力。

## 学习重点

- 判断是否真的该用 AI
- 判断该用 workflow、RAG、agent 还是规则系统
- 设计目标、边界、风险、指标、fallback

## 执行清单

1. 先写业务问题定义
2. 再写输入输出
3. 再判断适合的 AI 方案
4. 最后写评测指标与降级策略

## 面试表达

能够解释：

- 为什么这个问题适合或不适合 AI
- 为什么选择当前方案而不是其他方案
- 如果效果不稳定，该如何降级
'@ | Set-Content -Path "D:\zhangchong\ai-engineers-transformation\skills\ai-solution-design\SKILL.md" -Encoding UTF8
```

- [ ] **步骤 3：写入 `ai-engineer-foundation` 与 `ai-app-and-agent` skills**

```powershell
@'
# AI-Engineer-Foundation

## 定位

建立 AI 岗位所需的基础工程判断力。

## 学习重点

- Python
- API 与服务边界
- 数据存储
- 异步任务
- Docker 与部署
- 日志与调试

## 输出要求

- 能独立讲清服务边界
- 能说明为什么这样选存储
- 能说明日志、监控、失败恢复的基本方案
'@ | Set-Content -Path "D:\zhangchong\ai-engineers-transformation\skills\ai-engineer-foundation\SKILL.md" -Encoding UTF8

@'
# AI-App-and-Agent

## 定位

建立 AI 应用、工作流与 Agent 系统的核心能力。

## 学习重点

- Prompt 设计
- Tool Calling
- Workflow 拆解
- Agent 模式
- 上下文工程
- 长短期记忆

## 输出要求

- 能独立设计一个业务型工作流
- 能判断什么时候该用 agent，什么时候不该用
- 能把上下文、记忆、工具调用讲清楚
'@ | Set-Content -Path "D:\zhangchong\ai-engineers-transformation\skills\ai-app-and-agent\SKILL.md" -Encoding UTF8
```

- [ ] **步骤 4：写入 `data-and-evaluation` 与 `model-tuning-local-llm` skills**

```powershell
@'
# Data-and-Evaluation

## 定位

建立 AI 系统的评测、回归与迭代能力。

## 学习重点

- 评测集设计
- synthetic data
- 回归验证
- 定性与定量评估
- 质量、成本、延迟联合评估

## 输出要求

- 每个 AI 项目都必须有评测方案
- 每次改动都能说明是否真的变好了
'@ | Set-Content -Path "D:\zhangchong\ai-engineers-transformation\skills\data-and-evaluation\SKILL.md" -Encoding UTF8

@'
# Model-Tuning-and-Local-LLM

## 定位

在低预算前提下建立本地模型与轻量微调能力。

## 学习重点

- 开源模型选型
- LoRA / QLoRA
- 小规模训练实验
- 本地推理
- 效果验证

## 输出要求

- 能说明何时该做微调
- 能说明微调与 RAG、提示工程的边界
- 能完成轻量可验证实验
'@ | Set-Content -Path "D:\zhangchong\ai-engineers-transformation\skills\model-tuning-local-llm\SKILL.md" -Encoding UTF8
```

- [ ] **步骤 5：写入 `ai-system-optimization` 与 `offer-ready-execution` skills**

```powershell
@'
# AI-System-Optimization

## 定位

建立 AI 系统在延迟、吞吐、成本和恢复上的优化能力。

## 学习重点

- 缓存
- 路由
- Prompt 压缩
- 检索优化
- 批处理
- 失败恢复
- 成本与性能平衡

## 输出要求

- 能诊断慢、贵、不稳的原因
- 能提出可执行的优化方案
'@ | Set-Content -Path "D:\zhangchong\ai-engineers-transformation\skills\ai-system-optimization\SKILL.md" -Encoding UTF8

@'
# Offer-Ready-Execution

## 定位

把学习成果转化成可投递的项目、简历与面试表达。

## 学习重点

- 项目选题
- 简历表述
- 面试故事线
- 系统设计表达
- 业务场景表达

## 输出要求

- 每个项目都能提炼成简历句子
- 每个阶段都能形成可面试讲述的成果
'@ | Set-Content -Path "D:\zhangchong\ai-engineers-transformation\skills\offer-ready-execution\SKILL.md" -Encoding UTF8
```

- [ ] **步骤 6：检查所有 skills 是否含有一级标题**

运行：`Select-String -Path D:\zhangchong\ai-engineers-transformation\skills\*\SKILL.md -Pattern '^# '`  
预期：7 个 `SKILL.md` 文件都返回一级标题

- [ ] **步骤 7：提交 skills 骨架**

运行：

```powershell
git -C D:\zhangchong\ai-engineers-transformation add skills
git -C D:\zhangchong\ai-engineers-transformation commit -m "docs: add local skill system skeleton"
```

预期：生成提交 `docs: add local skill system skeleton`

---

### 任务 4：建立课程路线与第一周计划

**文件：**
- 创建：`D:\zhangchong\ai-engineers-transformation\curriculum\README.md`
- 创建：`D:\zhangchong\ai-engineers-transformation\curriculum\阶段一-建立-ai-工程骨架.md`
- 创建：`D:\zhangchong\ai-engineers-transformation\curriculum\阶段二-中级-ai-工程实战.md`
- 创建：`D:\zhangchong\ai-engineers-transformation\curriculum\阶段三-高级差异化与求职转化.md`
- 创建：`D:\zhangchong\ai-engineers-transformation\curriculum\week-01-启动周.md`
- 测试：课程文件结构和阶段主题检查

- [ ] **步骤 1：写入课程总览**

```powershell
@'
# 课程总览

## 阶段结构

1. 阶段一：建立 AI 工程骨架
2. 阶段二：中级 AI 工程实战
3. 阶段三：高级差异化与求职转化

## 节奏规则

- 每周一个核心 skill
- 每周一个实际任务
- 每 4-6 周一个阶段项目
- 每个阶段都要产出公开可用素材
'@ | Set-Content -Path "D:\zhangchong\ai-engineers-transformation\curriculum\README.md" -Encoding UTF8
```

- [ ] **步骤 2：写入三个阶段文档**

```powershell
@'
# 阶段一：建立 AI 工程骨架

## 目标

建立面向 AI 岗位的基础工程与应用认知。

## 核心模块

- AI-Solution-Design
- AI-Engineer-Foundation
- AI-App-and-Agent

## 阶段产物

- 学习系统初始化完成
- 一个业务型 AI 原型
- 阶段一复盘
'@ | Set-Content -Path "D:\zhangchong\ai-engineers-transformation\curriculum\阶段一-建立-ai-工程骨架.md" -Encoding UTF8

@'
# 阶段二：中级 AI 工程实战

## 目标

形成更接近真实岗位要求的系统设计与实现能力。

## 核心模块

- AI-App-and-Agent
- Data-and-Evaluation
- AI-System-Optimization

## 阶段产物

- 一个中型 AI 系统项目
- 评测与优化说明
- 中期面试表达材料
'@ | Set-Content -Path "D:\zhangchong\ai-engineers-transformation\curriculum\阶段二-中级-ai-工程实战.md" -Encoding UTF8

@'
# 阶段三：高级差异化与求职转化

## 目标

形成作品集、面试能力和高级差异化能力。

## 核心模块

- Model-Tuning-and-Local-LLM
- AI-System-Optimization
- Offer-Ready-Execution

## 阶段产物

- 2-3 个公开项目
- 简历与面试材料
- 系统设计表达模板
'@ | Set-Content -Path "D:\zhangchong\ai-engineers-transformation\curriculum\阶段三-高级差异化与求职转化.md" -Encoding UTF8
```

- [ ] **步骤 3：写入第一周启动计划**

```powershell
@'
# Week 01：启动周

## 本周主题

建立学习系统基础设施，并开始 AI 工程骨架的第一轮学习。

## 本周目标

- 初始化仓库
- 建立长期记忆体系
- 建立本地 skills 骨架
- 完成 setup 清单
- 明确阶段一项目题目候选

## 本周 skill

- AI-Solution-Design
- AI-Engineer-Foundation

## 本周任务

1. 完成仓库结构
2. 完成长期记忆文件
3. 完成 skills 骨架
4. 输出 3 个阶段一项目候选题目
5. 完成第一次学习会话记录

## 本周产出

- 初始化完成的仓库
- 第一份 session note
- 第一版阶段项目候选清单
'@ | Set-Content -Path "D:\zhangchong\ai-engineers-transformation\curriculum\week-01-启动周.md" -Encoding UTF8
```

- [ ] **步骤 4：检查课程文档是否齐全**

运行：`Get-ChildItem D:\zhangchong\ai-engineers-transformation\curriculum\*.md | Select-Object Name`  
预期：输出包含 `README.md`、三个阶段文档和 `week-01-启动周.md`

- [ ] **步骤 5：提交课程路线**

运行：

```powershell
git -C D:\zhangchong\ai-engineers-transformation add curriculum
git -C D:\zhangchong\ai-engineers-transformation commit -m "docs: add curriculum and week 01 plan"
```

预期：生成提交 `docs: add curriculum and week 01 plan`

---

### 任务 5：建立 setup 清单与低预算策略

**文件：**
- 创建：`D:\zhangchong\ai-engineers-transformation\setup\README.md`
- 创建：`D:\zhangchong\ai-engineers-transformation\setup\工具与环境检查清单.md`
- 创建：`D:\zhangchong\ai-engineers-transformation\setup\推荐-skills-与-tools.md`
- 创建：`D:\zhangchong\ai-engineers-transformation\setup\低预算本地模型路线.md`
- 测试：setup 文档完整性检查

- [ ] **步骤 1：写入 setup 总说明**

```powershell
@'
# Setup 总览

本目录记录学习系统启动前后的工具准备。

## 内容

- `工具与环境检查清单.md`：本地环境与基础工具
- `推荐-skills-与-tools.md`：建议安装的 skills 与工具
- `低预算本地模型路线.md`：在低预算条件下如何做本地模型实验
'@ | Set-Content -Path "D:\zhangchong\ai-engineers-transformation\setup\README.md" -Encoding UTF8
```

- [ ] **步骤 2：写入工具与环境检查清单**

```powershell
@'
# 工具与环境检查清单

## 必备工具

- Git
- Python 3.11+
- Node.js LTS
- Docker Desktop
- VS Code 或等价编辑器
- PowerShell 7（建议）

## AI 开发必备

- OpenAI / 其他模型 API Key
- 向量检索实验环境
- 基础数据库环境（SQLite / Postgres 二选一，先从轻量开始）
- 本地日志与调试习惯

## 启动前检查

- [ ] Git 可用
- [ ] Python 可用
- [ ] Node 可用
- [ ] Docker 可用
- [ ] 能正常记录环境变量
- [ ] 当前仓库已初始化为 Git 仓库
'@ | Set-Content -Path "D:\zhangchong\ai-engineers-transformation\setup\工具与环境检查清单.md" -Encoding UTF8
```

- [ ] **步骤 3：写入推荐 skills 与 tools**

```powershell
@'
# 推荐 Skills 与 Tools

## 推荐保留使用的本地技能

- `brainstorming`
- `writing-plans`
- `test-driven-development`
- `systematic-debugging`
- `verification-before-completion`
- `requesting-code-review`

## 与当前路线高度相关的技能

- `openai-docs`
- `playwright`
- `playwright-interactive`
- `gh-address-comments`
- `gh-fix-ci`
- `screenshot`

## 当前不急着优先的方向

- 以部署平台为主的技能可以放到做项目上线时再重点启用
- 与设计稿还原无关的技能暂不作为主线
'@ | Set-Content -Path "D:\zhangchong\ai-engineers-transformation\setup\推荐-skills-与-tools.md" -Encoding UTF8
```

- [ ] **步骤 4：写入低预算本地模型路线**

```powershell
@'
# 低预算本地模型路线

## 基本原则

- 先保证主线项目能跑通，不为本地模型牺牲整体节奏
- 微调以轻量可验证实验为主
- 优化优先于堆资源

## 推荐路线

1. 先完成 API 驱动的主项目闭环
2. 再选择轻量开源模型做本地推理实验
3. 需要任务增强时再做小规模 LoRA / QLoRA
4. 用评测集验证效果，而不是靠主观感觉

## 重点能力

- 模型选型判断
- 量化与推理资源认知
- prompt、RAG、微调三者边界
- 成本、效果、延迟的平衡
'@ | Set-Content -Path "D:\zhangchong\ai-engineers-transformation\setup\低预算本地模型路线.md" -Encoding UTF8
```

- [ ] **步骤 5：检查 setup 文档**

运行：`Get-ChildItem D:\zhangchong\ai-engineers-transformation\setup\*.md | Select-Object Name`  
预期：输出包含 4 个 setup 文档

- [ ] **步骤 6：提交 setup 文档**

运行：

```powershell
git -C D:\zhangchong\ai-engineers-transformation add setup
git -C D:\zhangchong\ai-engineers-transformation commit -m "docs: add setup checklist and low-budget strategy"
```

预期：生成提交 `docs: add setup checklist and low-budget strategy`

---

### 任务 6：建立第一周冲刺与启动记录

**文件：**
- 创建：`D:\zhangchong\ai-engineers-transformation\sprints\2026-04-week-01.md`
- 创建：`D:\zhangchong\ai-engineers-transformation\memory\session-notes\2026-04-06-session-01.md`
- 测试：第一周冲刺文档与第一份会话记录检查

- [ ] **步骤 1：写入第一周冲刺文档**

```powershell
@'
# 2026-04 Week 01 冲刺

## 冲刺目标

- 完成学习系统初始化
- 完成第一批长期记忆文档
- 完成第一批本地 skills
- 输出阶段一项目候选方向

## 预期产物

- 仓库基础设施齐全
- 进度看板开始可用
- 第一周课程文档可用
- 一份 session note

## 风险

- 容易把初始化做成纯文档工程
- 容易在工具安装上耗时过多

## 控制策略

- 先完成可运行骨架，再补细节
- 工具只安装当前阶段真正需要的
'@ | Set-Content -Path "D:\zhangchong\ai-engineers-transformation\sprints\2026-04-week-01.md" -Encoding UTF8
```

- [ ] **步骤 2：写入第一次学习会话记录**

```powershell
@'
# 学习会话记录

## 基本信息

- 日期：2026-04-06
- 会话编号：01
- 学习时长：2 小时
- 当前阶段：阶段一
- 当前主题：学习系统设计与初始化

## 今天学了什么

- 明确了 AI 工程师转型的整体路线
- 明确了作品集聚焦运营/增长场景
- 明确了 skill 化学习系统的结构

## 今天做了什么

- 完成成长系统设计文档
- 完成初始化实施计划

## 遇到的问题

- 当前仓库尚未初始化为 Git 仓库
- 本地长期记忆与 skills 体系尚未实际创建

## 新的理解

- 转型重点不是补全传统后端，而是建立 AI 岗位相关工程判断力
- 作品集必须贴近真实业务场景

## 下一步行动

- 初始化仓库
- 创建长期记忆文件
- 创建 skills 骨架
'@ | Set-Content -Path "D:\zhangchong\ai-engineers-transformation\memory\session-notes\2026-04-06-session-01.md" -Encoding UTF8
```

- [ ] **步骤 3：检查第一周记录文件**

运行：

```powershell
Get-Item D:\zhangchong\ai-engineers-transformation\sprints\2026-04-week-01.md
Get-Item D:\zhangchong\ai-engineers-transformation\memory\session-notes\2026-04-06-session-01.md
```

预期：两个文件都存在

- [ ] **步骤 4：提交第一周启动记录**

运行：

```powershell
git -C D:\zhangchong\ai-engineers-transformation add sprints memory\session-notes\2026-04-06-session-01.md
git -C D:\zhangchong\ai-engineers-transformation commit -m "docs: add week 01 sprint kickoff"
```

预期：生成提交 `docs: add week 01 sprint kickoff`

---

## 三、自检清单

在执行前，先对这个计划进行自检：

- 是否覆盖了设计稿中提到的长期记忆、skills、课程节奏、setup、第一周冲刺
- 是否所有 `.md` 和 `SKILL.md` 都明确为中文
- 是否所有路径都落在当前仓库内
- 是否每个任务都能独立验证
- 是否避免了“占位词”和“后补描述”这类模糊写法

## 四、执行完成标准

当以下条件都满足时，可以认为成长系统初始化完成：

- 仓库已初始化为 Git 仓库
- 长期记忆文件已创建并有初始内容
- 7 个本地 skill 已有中文骨架
- 三阶段路线与第一周计划已创建
- setup 文档与低预算路线已创建
- 第一周冲刺与第一次 session note 已落地
