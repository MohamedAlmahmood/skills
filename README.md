# Skills

Shared agent skills built to work seamlessly across **Codex**, **Claude**, and **Antigravity**.

## Included Skills

- **[mobile-dual-platform-design](./skills/mobile-dual-platform-design/SKILL.md)** — Native dual-platform mobile design system combining **Apple Liquid Glass (iOS)** and **Material 3 Expressive (Android)** with matched silky spring animations, app-wide dynamic theming (Warm Gold default + presets + custom color wheel in Light / Dark / Black), zero-flicker controls, and interactive preview-first workflow.

## Install

Clone and run the installer to link all skills into Codex, Claude, and Antigravity:

```bash
git clone https://github.com/MohamedAlmahmood/skills.git
cd skills
./install.sh
```

Or install directly with the Agent Skills CLI:

```bash
npx skills add MohamedAlmahmood/skills
```

## How It Works

Every skill lives under `skills/<skill-name>/SKILL.md` with standard YAML frontmatter (`name` + `description`). Running `./install.sh` symlinks each skill into:

- `~/.agents/skills/` (shared discovery for Codex & Antigravity)
- `~/.claude/skills/` (Claude)
- `~/.codex/skills/` (Codex)
- `~/.gemini/config/skills/` (Antigravity global config)
