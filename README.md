# Separating SaaS COGS vs OpEx to Accurately Measure Gross Margin (Tách bạch giá vốn SaaS (COGS) và chi phí vận hành (OpEx) đo biên gộp chuẩn)

> **Category / Danh mục:** Startup, SaaS & Business Finance | **Repository:** `vbc-official/str-saas-cogs-gross-margin-audit` | **License:** MIT

- **EN:** Audits chart-of-accounts classifications to cleanly separate SaaS Cost of Goods Sold (COGS) from Operating Expenses (OpEx), ensuring accurate Gross Margin reporting for investors.
- **VI:** **Tách bạch giá vốn SaaS (COGS) và chi phí vận hành (OpEx) đo biên gộp chuẩn** - Rà soát phân loại hệ thống tài khoản kế toán để tách riêng giá vốn hàng bán SaaS (COGS) khỏi chi phí hoạt động (OpEx), đảm bảo báo cáo biên lợi nhuận gộp chính xác trước nhà đầu tư.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Separating SaaS COGS vs OpEx to Accurately Measure Gross Margin** (**Tách bạch giá vốn SaaS (COGS) và chi phí vận hành (OpEx) đo biên gộp chuẩn**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Preparing financials for Series A/B diligence where investors benchmark SaaS Gross Margin (70-85%+).
- Detecting misclassified engineering salaries, AI inference costs, or customer success expenses.
- Designing a clean SaaS chart of accounts in QuickBooks, Xero, or NetSuite.

**Sample Prompts (EN / VI):**
- *"Use `str-saas-cogs-gross-margin-audit` to execute Separating SaaS COGS vs OpEx to Accurately Measure Gross Margin for my current project."*
- *"Áp dụng skill `str-saas-cogs-gross-margin-audit` (Tách bạch giá vốn SaaS (COGS) và chi phí vận hành (OpEx) đo biên gộp chuẩn) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Separating SaaS COGS vs OpEx to Accurately Measure Gross Margin."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Include all costs directly required to deliver and support the live production service in COGS.
- Separate Customer Support (maintaining live service -> COGS) from Customer Success / Account Management (driving renewals/upsells -> S&M).
- Separate DevOps/SRE maintaining production uptime (COGS) from Product Engineering building new features (R&D OpEx).

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Chart of Accounts & P&L** | Current general ledger expense categories and trailing 6-12 month P&L. |
| **Cloud & API Invoices** | AWS/GCP/Azure, LLM token/inference, database, CDN, and third-party data/SMS bills. |
| **Team Time Allocation** | Split of engineering vs DevOps, and support vs upsell/CS time. |
| **Onboarding & Services Data** | Costs of implementation specialists and amortization of capitalized software if any. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Chart of Accounts & P&L": "<Current general ledger expense categories and tr>",
  "Cloud & API Invoices": "<AWS/GCP/Azure, LLM token/inference, database, CD>",
  "Team Time Allocation": "<Split of engineering vs DevOps, and support vs u>",
  "Onboarding & Services Data": "<Costs of implementation specialists and amortiza>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Audit Infrastructure and Variable Delivery Costs
  - Tag production cloud hosting, CDN, LLM/AI API inference, payment gateway fees, and embedded third-party licenses as COGS.
  - Carve out staging/dev/test cloud environments used strictly for new feature development into R&D OpEx.

### Step 2: Allocate Technical Operations and Support Labor
  - Move Technical Support reps and Production SRE/DevOps time (based on documented role split) into COGS.
  - Keep product feature engineers in R&D and quota-carrying CSMs/Account Managers in S&M.

### Step 3: Classify Implementation and Onboarding Costs
  - Place mandatory customer onboarding labor and third-party implementation contractors into Services COGS.
  - Track Subscription Gross Margin separately from Services Gross Margin so low-margin onboarding does not obscure SaaS economics.

### Step 4: Recalculate Subscription and Blended Gross Margin
  - Compute Subscription Gross Margin = (Subscription Revenue - Subscription COGS) / Subscription Revenue.
  - Compute Blended Gross Margin and document any AI inference cost pressure by customer tier.

### Step 5: Document Accounting Policy Memo
  - Write a 1-page COGS allocation policy specifying exact % splits and GL account mappings for diligence.
  - Update accounting software rules so future bills code automatically.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- SaaS Subscription Gross Margin % = (Subscription Revenue - Production Hosting - Third-Party Runtime APIs - Support/DevOps Labor - Payment Fees) / Subscription Revenue.
- Benchmark Targets: Pure-play SaaS >= 75-85%; AI-heavy SaaS >= 60-75%; Tech-enabled Services 40-60%.
- Never bury production AI token costs or AWS hosting inside G&A or R&D.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Classifying all cloud hosting and customer support under OpEx to artificially report a 92% gross margin.
- [!] Lumping high-cost professional services with recurring SaaS without disclosing separate margins.
- [!] Failing to update DevOps/Support allocation percentages as team roles evolve.

### Verification Checklist
- [ ] Audited SaaS Chart of Accounts mapping (COGS vs R&D vs S&M vs G&A)
- [ ] Subscription vs Services Gross Margin bridge
- [ ] AI/Cloud variable cost per active customer analysis
- [ ] 1-page GAAP-aligned COGS Classification Policy memo

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/str-saas-cogs-gross-margin-audit.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\str-saas-cogs-gross-margin-audit` (Windows) or `~/.gemini/config/plugins/str-saas-cogs-gross-margin-audit` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/str-saas-cogs-gross-margin-audit/` into `.agents/skills/str-saas-cogs-gross-margin-audit` or `.claude/skills/str-saas-cogs-gross-margin-audit`.

### Repository Layout / Cấu trúc tệp
```text
str-saas-cogs-gross-margin-audit/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/str-saas-cogs-gross-margin-audit/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
