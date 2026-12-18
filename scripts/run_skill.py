#!/usr/bin/env python3
"""Python runner and input validator for str-saas-cogs-gross-margin-audit."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "390",
  "slug": "str-saas-cogs-gross-margin-audit",
  "title": "Separating SaaS COGS vs OpEx to Accurately Measure Gross Margin",
  "description": "Audits chart-of-accounts classifications to cleanly separate SaaS Cost of Goods Sold (COGS) from Operating Expenses (OpEx), ensuring accurate Gross Margin reporting for investors.",
  "category": "Startup, SaaS & Business Finance",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Chart of Accounts & P&L",
      "detail": "Current general ledger expense categories and trailing 6-12 month P&L."
    },
    {
      "field": "Cloud & API Invoices",
      "detail": "AWS/GCP/Azure, LLM token/inference, database, CDN, and third-party data/SMS bills."
    },
    {
      "field": "Team Time Allocation",
      "detail": "Split of engineering vs DevOps, and support vs upsell/CS time."
    },
    {
      "field": "Onboarding & Services Data",
      "detail": "Costs of implementation specialists and amortization of capitalized software if any."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Audit Infrastructure and Variable Delivery Costs",
      "actions": [
        "Tag production cloud hosting, CDN, LLM/AI API inference, payment gateway fees, and embedded third-party licenses as COGS.",
        "Carve out staging/dev/test cloud environments used strictly for new feature development into R&D OpEx."
      ]
    },
    {
      "stepTitle": "Allocate Technical Operations and Support Labor",
      "actions": [
        "Move Technical Support reps and Production SRE/DevOps time (based on documented role split) into COGS.",
        "Keep product feature engineers in R&D and quota-carrying CSMs/Account Managers in S&M."
      ]
    },
    {
      "stepTitle": "Classify Implementation and Onboarding Costs",
      "actions": [
        "Place mandatory customer onboarding labor and third-party implementation contractors into Services COGS.",
        "Track Subscription Gross Margin separately from Services Gross Margin so low-margin onboarding does not obscure SaaS economics."
      ]
    },
    {
      "stepTitle": "Recalculate Subscription and Blended Gross Margin",
      "actions": [
        "Compute Subscription Gross Margin = (Subscription Revenue - Subscription COGS) / Subscription Revenue.",
        "Compute Blended Gross Margin and document any AI inference cost pressure by customer tier."
      ]
    },
    {
      "stepTitle": "Document Accounting Policy Memo",
      "actions": [
        "Write a 1-page COGS allocation policy specifying exact % splits and GL account mappings for diligence.",
        "Update accounting software rules so future bills code automatically."
      ]
    }
  ],
  "rules": [
    "SaaS Subscription Gross Margin % = (Subscription Revenue - Production Hosting - Third-Party Runtime APIs - Support/DevOps Labor - Payment Fees) / Subscription Revenue.",
    "Benchmark Targets: Pure-play SaaS >= 75-85%; AI-heavy SaaS >= 60-75%; Tech-enabled Services 40-60%.",
    "Never bury production AI token costs or AWS hosting inside G&A or R&D."
  ],
  "pitfalls": [
    "Classifying all cloud hosting and customer support under OpEx to artificially report a 92% gross margin.",
    "Lumping high-cost professional services with recurring SaaS without disclosing separate margins.",
    "Failing to update DevOps/Support allocation percentages as team roles evolve."
  ],
  "checklist": [
    "Audited SaaS Chart of Accounts mapping (COGS vs R&D vs S&M vs G&A)",
    "Subscription vs Services Gross Margin bridge",
    "AI/Cloud variable cost per active customer analysis",
    "1-page GAAP-aligned COGS Classification Policy memo"
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
