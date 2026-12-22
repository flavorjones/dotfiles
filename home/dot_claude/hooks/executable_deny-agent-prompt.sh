#!/usr/bin/env bash
# PermissionRequest hook: in bypassPermissions mode, refuse a permission prompt raised by
# a subagent or in-process teammate. Claude Code shows a teammate's prompt in the lead
# session and waits for an answer with no time limit.
# With no output, Claude Code prompts as usual. That is what the main session gets, and
# what an agent in any other mode gets, because there you chose to be asked.
set -euo pipefail

jq 'if .agent_id and .permission_mode == "bypassPermissions" then {
  hookSpecificOutput: {
    hookEventName: "PermissionRequest",
    decision: {
      behavior: "deny",
      message: "Refused by ~/.claude/hooks/deny-agent-prompt.sh: this call needs approval, and the hook refuses approval prompts from subagents so that they never wait. If it is a Bash command that deletes nothing, rewrite it in simpler shell and send it again. Otherwise do not retry: report it to the agent that launched you."
    }
  }
} else empty end'
