import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
