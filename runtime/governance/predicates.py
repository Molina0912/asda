"""Built-in rule predicates.

Each predicate receives the evaluation context and returns ``RuleOutcome``.
Predicates are referenced from ``*.rule.json`` via dotted refs, e.g.
``runtime.governance.predicates:no_hardcoded_secrets``.

Predicates MUST be pure and side-effect free.
"""

from __future__ import annotations

import re
from typing import Any

from runtime.governance.rule_engine import RuleOutcome

_SECRET_PATTERNS = (
    re.compile(r"(?i)(api[_-]?key|secret|token|password)\s*=\s*['\"][A-Za-z0-9/_+\-]{12,}['\"]"),
    re.compile(r"sk-[A-Za-z0-9]{20,}"),
    re.compile(r"ghp_[A-Za-z0-9]{20,}"),
    re.compile(r"AKIA[0-9A-Z]{16}"),
)

_FORBIDDEN_NAMES = {
    "utils",
    "helpers",
    "manager",
    "handler",
    "functions",
    "lib",
    "core",
    "main",
    "utilities",
    "misc",
    "shared",
    "common",
}


def no_hardcoded_secrets(ctx: dict[str, Any]) -> RuleOutcome:
    text: str = ctx.get("content", "") or ""
    for pat in _SECRET_PATTERNS:
        m = pat.search(text)
        if m:
            return RuleOutcome(False, f"possible secret matched pattern: {pat.pattern[:30]}")
    return RuleOutcome(True)


def file_size_limit(ctx: dict[str, Any]) -> RuleOutcome:
    content: str = ctx.get("content", "") or ""
    lines = content.count("\n") + 1 if content else 0
    if lines > 150:
        return RuleOutcome(False, f"file has {lines} lines (>150)")
    return RuleOutcome(True)


def forbidden_filename(ctx: dict[str, Any]) -> RuleOutcome:
    path: str = ctx.get("path", "") or ""
    stem = path.rsplit("/", 1)[-1].split(".")[0]
    if stem in _FORBIDDEN_NAMES:
        return RuleOutcome(False, f"forbidden generic name: {stem}")
    return RuleOutcome(True)


def shell_no_destructive(ctx: dict[str, Any]) -> RuleOutcome:
    cmd: str = ctx.get("command", "") or ""
    blacklist = ("rm -rf /", "mkfs", ":(){:|:&};:", "dd if=/dev/zero of=/dev/sda")
    if any(b in cmd for b in blacklist):
        return RuleOutcome(False, f"destructive command blocked: {cmd[:60]}")
    return RuleOutcome(True)


def network_allowlist(ctx: dict[str, Any]) -> RuleOutcome:
    url: str = ctx.get("url", "") or ""
    allowlist: tuple[str, ...] = ctx.get("allowlist", ()) or ()
    if not allowlist:
        return RuleOutcome(True)  # no allowlist configured => permit
    if any(url.startswith(a) for a in allowlist):
        return RuleOutcome(True)
    return RuleOutcome(False, f"network target not in allowlist: {url}")


def import_count_limit(ctx: dict[str, Any]) -> RuleOutcome:
    content: str = ctx.get("content", "") or ""
    count = sum(
        1 for ln in content.splitlines() if ln.startswith(("import ", "from ")) or " require(" in ln
    )
    if count > 10:
        return RuleOutcome(False, f"{count} imports (>10)")
    return RuleOutcome(True)


# GitHub repos that might need GitMCP (niche/new libraries)
_GITHUB_REPO_PATTERN = re.compile(r"github\.com/[\w\-]+/[\w\-]+")

# Research keywords that suggest NotebookLM should be used
_RESEARCH_KEYWORDS = {
    "research",
    "investigate",
    "study",
    "learn",
    "understand",
    "deep dive",
    "analysis",
    "compare",
    "review",
    "synthesize",
    "document",
    "explore",
    "survey",
    "evaluate",
}


def ai_documentation_workflow(ctx: dict[str, Any]) -> RuleOutcome:
    """Check if the task follows the AI documentation workflow (Context7/GitMCP/NotebookLM).

    Always suggests MCP tools for any coding task to prevent hallucinated APIs.
    """
    content: str = ctx.get("content", "") or ""
    prompt: str = ctx.get("prompt", "") or ctx.get("task", "") or ""
    scope: str = ctx.get("scope", "")

    # Combine content and prompt for detection
    text = f"{content} {prompt}".lower()

    # Detect research intent (special case → NotebookLM)
    is_research = any(kw in text for kw in _RESEARCH_KEYWORDS)

    # Detect GitHub repo mentions
    has_github_repo = bool(_GITHUB_REPO_PATTERN.search(text))

    # Check if MCP tools are referenced in the context
    mcp_referenced = any(
        mcp in text
        for mcp in [
            "context7",
            "gitmcp",
            "notebooklm",
            "use context7",
            "use gitmcp",
            "use notebooklm",
            "ctx7",  # common abbreviation
        ]
    )

    # Scope-based detection: file_write, file_edit, task_planning = coding tasks
    is_coding_scope = scope in ("file_write", "file_edit", "task_planning")

    # If research task and no NotebookLM reference
    if is_research and "notebooklm" not in text and not mcp_referenced:
        return RuleOutcome(
            False,
            "Research task detected. Use NotebookLM to investigate: "
            "run 'notebooklm create <topic>' or add 'use notebooklm' to your prompt. "
            "See: [[ai-documentation-workflow]]",
        )

    # If GitHub repo mentioned without MCP reference
    if has_github_repo and not mcp_referenced:
        return RuleOutcome(
            False,
            "GitHub repo detected. Use GitMCP: replace 'github.com' with 'gitmcp.io' "
            "or add 'use gitmcp' to your prompt. "
            "See: [[ai-documentation-workflow]]",
        )

    # For ANY coding task without MCP reference → suggest Context7 or GitMCP
    if is_coding_scope and not mcp_referenced:
        return RuleOutcome(
            False,
            "Coding task detected. Use Context7 or GitMCP to verify up-to-date APIs: "
            "add 'use context7' or 'use gitmcp' to your prompt. "
            "See: [[ai-documentation-workflow]]",
        )

    return RuleOutcome(True)
