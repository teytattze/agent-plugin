# agent-plugin

Personal coding skills and agents for Claude Code.

- `skills/<name>/SKILL.md`
- `agents/<name>.md`

Project docs and shared context live under `.agent-plugin/` in each repo. In a codebase with its own docs and agent config, run `/agent-plugin:setup-codebase` first. It copies the codebase's rules into a git-ignored `.agent-plugin/`, switches off the codebase's own skills, rules, and hooks for you only, and keeps the plugin's files out of git.

Install:

    claude plugin marketplace add ~/Projects/agent-plugin
    claude plugin install agent-plugin@agent-plugin
