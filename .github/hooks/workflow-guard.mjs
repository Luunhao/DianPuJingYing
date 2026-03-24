import fs from 'node:fs';

const mode = process.argv[2];
const scope = process.argv[3] ?? 'default';

function readStdinJson() {
  const rawInput = fs.readFileSync(0, 'utf8');
  if (!rawInput.trim()) {
    return {};
  }
  return JSON.parse(rawInput);
}

function writeJson(value) {
  process.stdout.write(JSON.stringify(value));
}

function includesAny(text, needles) {
  const lowerText = text.toLowerCase();
  return needles.some((needle) => lowerText.includes(needle.toLowerCase()));
}

function missingTokens(text, requiredTokens) {
  const lowerText = text.toLowerCase();
  return requiredTokens.filter((token) => !lowerText.includes(token.toLowerCase()));
}

function normalizePath(pathText) {
  return String(pathText).replace(/\\/g, '/').replace(/^\.\//, '').toLowerCase();
}

function gatherCandidateStrings(value, collected = []) {
  if (value == null) {
    return collected;
  }

  if (typeof value === 'string') {
    collected.push(value);
    return collected;
  }

  if (typeof value === 'number' || typeof value === 'boolean') {
    collected.push(String(value));
    return collected;
  }

  if (Array.isArray(value)) {
    for (const item of value) {
      gatherCandidateStrings(item, collected);
    }
    return collected;
  }

  if (typeof value === 'object') {
    for (const [key, childValue] of Object.entries(value)) {
      const lowerKey = key.toLowerCase();
      if (lowerKey.includes('path') || lowerKey.includes('file') || lowerKey.includes('command') || lowerKey.includes('script')) {
        gatherCandidateStrings(childValue, collected);
      } else if (typeof childValue === 'object') {
        gatherCandidateStrings(childValue, collected);
      }
    }
  }

  return collected;
}

function hasDangerousCommand(commandText) {
  const lowerText = commandText.toLowerCase();
  return [
    'rm -rf',
    'rmdir /s /q',
    'del /f /q',
    'git reset --hard',
    'git clean -fdx',
    'remove-item -recurse -force',
    'drop table',
    'truncate table',
  ].some((needle) => lowerText.includes(needle));
}

function isProtectedWorkflowPath(candidatePath) {
  const normalizedPath = normalizePath(candidatePath);
  return normalizedPath === 'agents.md'
    || normalizedPath.startsWith('.github/hooks/')
    || normalizedPath.startsWith('.github/agents/')
    || normalizedPath.startsWith('.github/prompts/')
    || normalizedPath.startsWith('.github/instructions/')
    || normalizedPath.startsWith('.github/skills/');
}

function transcriptHasWorkflowContext(rawText) {
  const relevantText = extractRelevantTranscriptText(rawText);
  return includesAny(relevantText, [
    'OpenSpec',
    'workflow-guard',
    'burger-shop-dev-flow',
    'Workflow Optimizer',
    'burger-shop-workflow-guard',
    'AGENTS.md',
  ]);
}

function tryParseJson(rawText) {
  try {
    return JSON.parse(rawText);
  } catch {
    return null;
  }
}

function valueToText(value) {
  if (value == null) {
    return '';
  }
  if (typeof value === 'string') {
    return value;
  }
  if (typeof value === 'number' || typeof value === 'boolean') {
    return String(value);
  }
  if (Array.isArray(value)) {
    return value.map(valueToText).filter(Boolean).join('\n');
  }
  if (typeof value === 'object') {
    const orderedKeys = ['content', 'text', 'prompt', 'message', 'response', 'reason', 'stopReason', 'additionalContext', 'tool_response'];
    const collected = [];
    for (const key of orderedKeys) {
      if (key in value) {
        const nestedText = valueToText(value[key]);
        if (nestedText) {
          collected.push(nestedText);
        }
      }
    }
    if (collected.length > 0) {
      return collected.join('\n');
    }
    return Object.values(value).map(valueToText).filter(Boolean).join('\n');
  }
  return '';
}

function isAssistantLike(entry) {
  if (entry == null || typeof entry !== 'object') {
    return false;
  }

  const roleCandidates = [entry.role, entry.type, entry.author?.role, entry.message?.role, entry.sender];
  return roleCandidates.some((candidate) => typeof candidate === 'string' && ['assistant', 'agent', 'model', 'copilot'].includes(candidate.toLowerCase()));
}

function extractTranscriptEntries(parsedTranscript) {
  if (Array.isArray(parsedTranscript)) {
    return parsedTranscript;
  }

  if (parsedTranscript && typeof parsedTranscript === 'object') {
    const arrayKeys = ['messages', 'turns', 'events', 'items', 'conversation', 'transcript'];
    for (const key of arrayKeys) {
      if (Array.isArray(parsedTranscript[key])) {
        return parsedTranscript[key];
      }
    }
  }

  return [];
}

function extractRelevantTranscriptText(rawText) {
  const parsed = tryParseJson(rawText);
  if (parsed == null) {
    return rawText;
  }

  const entries = extractTranscriptEntries(parsed);
  if (entries.length === 0) {
    return valueToText(parsed) || rawText;
  }

  for (let index = entries.length - 1; index >= 0; index -= 1) {
    const entry = entries[index];
    if (isAssistantLike(entry)) {
      const entryText = valueToText(entry);
      if (entryText) {
        return entryText;
      }
    }
  }

  return valueToText(entries[entries.length - 1]) || rawText;
}

const defaultSessionContext = '汉堡店仓库默认流程：substantive 任务请优先使用 burger-shop-dev-flow.prompt.md；每轮开始先检查 git worktree 是否干净，若脏则优先清理/提交；每轮结束再次检查 git status，并判断是否需要 push 或 release；每轮结束必须包含 Workflow Optimizer 和 Commit convention check；hooks 负责在会话开始注入上下文，并在停止时检查报告完整性。';
const workflowOptimizerSessionContext = 'Workflow Optimizer 专用上下文：优先审查角色协作、交接、节奏和效率；给出一个最小可执行的流程改进；最终输出必须包含以下固定模板：Workflow review note、Bottleneck list、Recommendation、Next step。';

const requiredReportTokens = [
  'OpenSpec Workflow Architect:',
  'Simulation Product Manager:',
  'Project Orchestrator:',
  'Game Designer:',
  'Design judgment:',
  'Next design recommendation:',
  'Role gaps:',
  'Godot Gameplay Scripter:',
  'UI Designer:',
  'Reality Checker:',
  'Workflow Optimizer:',
  'Git Workflow Master:',
  'GitHub Release Manager:',
  'GitHub Actions Engineer:',
  'Git status (start):',
  'Git status (end):',
  'Push check:',
  'Release check:',
  'Commit convention check:',
];

const requiredWorkflowOptimizerTokens = [
  'Workflow review note:',
  'Bottleneck list:',
  'Recommendation:',
  'Next step:',
];

const sessionContext = scope === 'WorkflowOptimizer' ? workflowOptimizerSessionContext : defaultSessionContext;
const scopedRequiredTokens = scope === 'WorkflowOptimizer' ? requiredWorkflowOptimizerTokens : requiredReportTokens;

switch (mode) {
  case 'SessionStart': {
    writeJson({
      hookSpecificOutput: {
        hookEventName: 'SessionStart',
        additionalContext: sessionContext,
      },
    });
    process.exit(0);
  }
  case 'PreToolUse': {
    const payload = readStdinJson();
    const toolName = String(payload.tool_name ?? '').toLowerCase();
    const candidateTexts = gatherCandidateStrings(payload.tool_input ?? {});
    const transcript = payload.transcript_path && fs.existsSync(payload.transcript_path)
      ? fs.readFileSync(payload.transcript_path, 'utf8')
      : '';

    const commandText = candidateTexts.join('\n');
    if ((toolName.includes('terminal') || toolName.includes('shell') || toolName.includes('bash')) && hasDangerousCommand(commandText)) {
      writeJson({
        hookSpecificOutput: {
          hookEventName: 'PreToolUse',
          permissionDecision: 'deny',
          permissionDecisionReason: '已阻止危险终端命令。',
        },
      });
      process.exit(0);
    }

    const protectedPaths = candidateTexts.filter((item) => isProtectedWorkflowPath(item));
    if (protectedPaths.length > 0 && !transcriptHasWorkflowContext(transcript)) {
      writeJson({
        hookSpecificOutput: {
          hookEventName: 'PreToolUse',
          permissionDecision: 'deny',
          permissionDecisionReason: `编辑受保护的 .github 工作流文件需要明确的 OpenSpec 或工作流上下文：${protectedPaths.join('、')}`,
        },
      });
      process.exit(0);
    }

    writeJson({ continue: true });
    process.exit(0);
  }
  case 'Stop': {
    const payload = readStdinJson();

    if (payload.stop_hook_active) {
      writeJson({ continue: true });
      process.exit(0);
    }

    if (!payload.transcript_path || !fs.existsSync(payload.transcript_path)) {
      writeJson({ continue: true });
      process.exit(0);
    }

    const transcript = fs.readFileSync(payload.transcript_path, 'utf8');
    const relevantTranscript = scope === 'WorkflowOptimizer' ? extractRelevantTranscriptText(transcript) : transcript;
    const shouldEnforce = scope === 'WorkflowOptimizer' || includesAny(relevantTranscript, [
      'burger-shop-dev-flow',
      'OpenSpec Workflow Architect',
      'Workflow Optimizer',
      '汉堡店',
      'burger shop',
      'OpenSpec',
    ]);

    if (!shouldEnforce) {
      writeJson({ continue: true });
      process.exit(0);
    }

    const missing = missingTokens(relevantTranscript, scopedRequiredTokens);

    if (missing.length > 0) {
      writeJson({
        hookSpecificOutput: {
          hookEventName: 'Stop',
          decision: 'block',
          reason: `请补全本轮报告，缺少：${missing.join('、')}`,
        },
      });
      process.exit(0);
    }

    writeJson({ continue: true });
    process.exit(0);
  }
  default: {
    writeJson({ continue: true });
    process.exit(0);
  }
}
