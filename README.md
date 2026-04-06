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

## 自举

从仓库根目录运行 `powershell -ExecutionPolicy Bypass -File scripts/bootstrap-learning-repo.ps1`，脚本会确保目录结构，并在缺失时生成 `README.md`、`docs/README.md` 和 `.gitignore`；想要强制覆盖这些文件请加 `-Force`。执行完成后会打印已确保的目录列表与说明。
