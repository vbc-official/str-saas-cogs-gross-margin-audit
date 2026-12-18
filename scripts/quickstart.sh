#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="390"
SKILL_SLUG="str-saas-cogs-gross-margin-audit"
REPO_URL="https://github.com/vbc-official/str-saas-cogs-gross-margin-audit.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Chart of Accounts & P&L" "Current general ledger expense categories and trailing 6-12 month P&L."
  printf '  - %s: %s\n' "Cloud & API Invoices" "AWS/GCP/Azure, LLM token/inference, database, CDN, and third-party data/SMS bills."
  printf '  - %s: %s\n' "Team Time Allocation" "Split of engineering vs DevOps, and support vs upsell/CS time."
  printf '  - %s: %s\n' "Onboarding & Services Data" "Costs of implementation specialists and amortization of capitalized software if any."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Audited SaaS Chart of Accounts mapping (COGS vs R&D vs S&M vs G&A)"
  printf '%s\n' "2. [ ] Subscription vs Services Gross Margin bridge"
  printf '%s\n' "3. [ ] AI/Cloud variable cost per active customer analysis"
  printf '%s\n' "4. [ ] 1-page GAAP-aligned COGS Classification Policy memo"
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
