## Context

当前项目正处在持续迭代阶段，工作流已经要求每轮包含 OpenSpec、验证、Workflow Optimizer、Git status、Push check 和 Release check。但 Game Designer 仍然缺少明确的“每轮必须给出设计判断”的约束，容易退化成复核性质的空话。这个变更要把 Game Designer 定位为持续输出设计建议、节奏判断和角色缺口审查的角色。

## Goals / Non-Goals

**Goals:**
- 让 Game Designer 每轮都提供建设性的玩法建议，而不是被动复核。
- 让 Game Designer 主动识别核心循环、节奏、经济、留存或表现层的下一步设计重点。
- 让 Game Designer 检查团队角色覆盖是否存在缺口，并在缺口存在时明确上报。
- 让这些要求能被 round report 和 workflow guard 一致地检查。

**Non-Goals:**
- 不改变 Game Designer 之外的角色职责边界。
- 不引入新的自动化角色分配系统。
- 不要求每轮都真的创建新角色；只要求明确指出缺口或确认没有缺口。
- 不把 Game Designer 改成产品经理的替代品。

## Decisions

1. **把 Game Designer 定义为每轮的设计决策输出者**
   - Game Designer 必须给出至少一条可执行的设计建议，且建议要能落在玩法循环、节奏、经济、留存或反馈表现上。
   - 原因：这个角色的价值在于提升游戏质量，而不是复读已知状态。
   - 备选方案：只要求复核现状。放弃原因是无法推动项目变好。

2. **把角色缺口审查纳入 Game Designer 的责任**
   - 如果当前工作流缺少某个关键角色、或者当前轮次明显缺少某类设计视角，Game Designer 必须报告出来。
   - 原因：项目需要有人持续提醒团队补齐能力，而不是等问题积累。
   - 备选方案：由 Workflow Optimizer 单独负责。放弃原因是角色缺口提示会被挤到流程边缘。

3. **用固定报告字段约束输出质量**
   - Game Designer 的每轮输出至少包含设计判断、下一步建议、角色缺口检查三部分中的两项，且必须具体。
   - 原因：这样能避免空泛表态。
   - 备选方案：自由发挥。放弃原因是容易退化为无信息输出。

4. **让 workflow guard 检查可执行语义，而不只是角色名**
   - 除了角色名称本身，守卫还要检查 Game Designer 是否真的提供了设计判断和建议。
   - 原因：只有 token 存在不足以防止空报。
   - 备选方案：只检查标题。放弃原因是无法拦截模板化空内容。

## Risks / Trade-offs

- [Risk] 规则更严格后，round report 可能更长 → [Mitigation] 限制 Game Designer 输出关注点，只要求一条主建议和一条角色缺口结论。
- [Risk] 过度要求设计评论会让每轮都像评审会 → [Mitigation] 允许“确认无缺口，但建议 X”这种轻量输出。
- [Risk] 规则不一致会让 hook 和文档打架 → [Mitigation] 同步更新 prompt、instructions 和 workflow guard。

## Migration Plan

1. 更新 round report 规则，要求 Game Designer 输出具体设计判断和角色缺口检查。
2. 更新默认 workflow，明确 Game Designer 负责给出建设性设计建议。
3. 更新 workflow guard，让 stop hook 检查 Game Designer 的设计语义。
4. 更新 AGENTS.md 和 copilot instructions，保持总纲一致。
5. 归档 change 后，后续轮次按照新规则执行并观察是否还存在空报。

## Open Questions

- 是否需要将“角色缺口检查”固定为每轮必填字段，还是允许在无缺口时简写为“无缺口”。
- 是否要在后续把 Game Designer 再细分成“玩法设计”和“视觉表现”两个子职责。