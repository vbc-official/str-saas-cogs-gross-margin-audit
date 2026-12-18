---
name: str-saas-cogs-gross-margin-audit
description: >-
  Use when: Preparing financials for Series A/B diligence where investors benchmark SaaS Gross Margin (70-85%+). Audits chart-of-accounts classifications to cleanly separate SaaS Cost of Goods Sold (COGS) from Operating Expenses (OpEx), ensuring accurate Gross Margin reporting for investors. Produces: Audited SaaS Chart of Accounts mapping (COGS vs R&D vs S&M vs G&A). | Kích hoạt khi cần: Tách bạch giá vốn SaaS (COGS) và chi phí vận hành (OpEx) đo biên gộp chuẩn - Rà soát phân loại hệ thống tài khoản kế toán để tách riêng giá vốn hàng bán SaaS (COGS) khỏi chi phí hoạt động (OpEx), đảm bảo báo cáo biên lợi nhuận gộp chính xác trước nhà đầu tư..
---

# Separating SaaS COGS vs OpEx to Accurately Measure Gross Margin (Tách bạch giá vốn SaaS (COGS) và chi phí vận hành (OpEx) đo biên gộp chuẩn)

> **Language Rule / Quy tắc ngôn ngữ:** Respond in the user's language (English or Vietnamese) or bilingually when requested.
> **Category / Danh mục:** Startup, SaaS & Business Finance | **Repository:** `vbc-official/str-saas-cogs-gross-margin-audit`
> **VI Summary:** Rà soát phân loại hệ thống tài khoản kế toán để tách riêng giá vốn hàng bán SaaS (COGS) khỏi chi phí hoạt động (OpEx), đảm bảo báo cáo biên lợi nhuận gộp chính xác trước nhà đầu tư.

## 1. When to Use / Khi nào kích hoạt
- Preparing financials for Series A/B diligence where investors benchmark SaaS Gross Margin (70-85%+).
- Detecting misclassified engineering salaries, AI inference costs, or customer success expenses.
- Designing a clean SaaS chart of accounts in QuickBooks, Xero, or NetSuite.

## 2. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn
- Include all costs directly required to deliver and support the live production service in COGS.
- Separate Customer Support (maintaining live service -> COGS) from Customer Success / Account Management (driving renewals/upsells -> S&M).
- Separate DevOps/SRE maintaining production uptime (COGS) from Product Engineering building new features (R&D OpEx).

## 3. Required Inputs / Dữ liệu đầu vào
| Input Field | Requirement & Format |
| :--- | :--- |
| **Chart of Accounts & P&L** | Current general ledger expense categories and trailing 6-12 month P&L. |
| **Cloud & API Invoices** | AWS/GCP/Azure, LLM token/inference, database, CDN, and third-party data/SMS bills. |
| **Team Time Allocation** | Split of engineering vs DevOps, and support vs upsell/CS time. |
| **Onboarding & Services Data** | Costs of implementation specialists and amortization of capitalized software if any. |

## 4. Step-by-Step Workflow / Quy trình thực hiện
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

## 5. Rules, Formulas & Guardrails / Quy tắc kiểm soát
- SaaS Subscription Gross Margin % = (Subscription Revenue - Production Hosting - Third-Party Runtime APIs - Support/DevOps Labor - Payment Fees) / Subscription Revenue.
- Benchmark Targets: Pure-play SaaS >= 75-85%; AI-heavy SaaS >= 60-75%; Tech-enabled Services 40-60%.
- Never bury production AI token costs or AWS hosting inside G&A or R&D.

## 6. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu
### Common Pitfalls to Avoid
- [!] Classifying all cloud hosting and customer support under OpEx to artificially report a 92% gross margin.
- [!] Lumping high-cost professional services with recurring SaaS without disclosing separate margins.
- [!] Failing to update DevOps/Support allocation percentages as team roles evolve.

### Verification Checklist
- [ ] Audited SaaS Chart of Accounts mapping (COGS vs R&D vs S&M vs G&A)
- [ ] Subscription vs Services Gross Margin bridge
- [ ] AI/Cloud variable cost per active customer analysis
- [ ] 1-page GAAP-aligned COGS Classification Policy memo
