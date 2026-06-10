#!/usr/bin/env bash

# Resolve a local Agent Taste Kit skill alias to its SKILL.md path.
# Usage: source ./skill.sh premium-frontend

_agent_taste_skill_root="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

agent_taste_skill_path() {
  case "$1" in
    premium-frontend) printf '%s\n' "$_agent_taste_skill_root/skills/premium-frontend/SKILL.md" ;;
    redesign-audit) printf '%s\n' "$_agent_taste_skill_root/skills/redesign-audit/SKILL.md" ;;
    image-to-code) printf '%s\n' "$_agent_taste_skill_root/skills/image-to-code/SKILL.md" ;;
    visual-reference-web) printf '%s\n' "$_agent_taste_skill_root/skills/visual-reference-web/SKILL.md" ;;
    visual-reference-mobile) printf '%s\n' "$_agent_taste_skill_root/skills/visual-reference-mobile/SKILL.md" ;;
    brand-system) printf '%s\n' "$_agent_taste_skill_root/skills/brand-system/SKILL.md" ;;
    full-output) printf '%s\n' "$_agent_taste_skill_root/skills/full-output/SKILL.md" ;;
    minimalist-interface) printf '%s\n' "$_agent_taste_skill_root/skills/minimalist-interface/SKILL.md" ;;
    brutalist-interface) printf '%s\n' "$_agent_taste_skill_root/skills/brutalist-interface/SKILL.md" ;;
    design-system-md) printf '%s\n' "$_agent_taste_skill_root/skills/design-system-md/SKILL.md" ;;
    ""|-h|--help)
      cat <<'HELP'
Usage: source ./skill.sh <skill-name>

Available skills:
  premium-frontend
  redesign-audit
  image-to-code
  visual-reference-web
  visual-reference-mobile
  brand-system
  full-output
  minimalist-interface
  brutalist-interface
  design-system-md
HELP
      return 0
      ;;
    *)
      printf 'Unknown skill: %s\n' "$1" >&2
      return 1
      ;;
  esac
}

if [[ "${BASH_SOURCE[0]}" != "$0" ]]; then
  if [[ -n "${1:-}" ]]; then
    agent_taste_skill_path "$1"
  fi
else
  agent_taste_skill_path "${1:-}"
fi
