# Client Presentation Guide

## Purpose

Use this guide to present the Come N' Meatshop Inventory Management System to a client. The goal is to explain the business problem it addresses, demonstrate the main workflows, and collect feedback without making claims beyond the current implementation.

## Before the presentation

- Start Laragon and confirm Apache and MySQL are running.
- Open the application and sign in once with an authorized demo account for each role you plan to show.
- Confirm sample products have enough stock for a demonstration sale. Prefer a clearly identified demo product or test database.
- Check that the dashboard, inventory, sales history, and reports open successfully.
- Review [PROJECT_DOCUMENTATION.md](PROJECT_DOCUMENTATION.md) and [MANUAL_TEST_CASES.md](MANUAL_TEST_CASES.md) for feature details and test expectations.
- Keep demo credentials private. Do not display passwords, database tools, backup files, or customer/staff personal data during the presentation.
- Avoid restoring a backup or importing the schema/sample data during the demo. These actions can replace current database contents.
- If using a live database, get permission before creating, editing, voiding, or deleting a sale. Explain that a recorded sale changes inventory.
- Prepare screenshots or a short recording as a fallback in case the local server or network is unavailable.

## Suggested presentation flow (8–12 minutes)

### 1. Welcome and objective (1 minute)

**Suggested introduction:**

Give a short overview of the intended benefit: keeping inventory and sales information organized and making routine store activity easier to review.

### 2. Sign in and explain roles (1 minute)

Briefly explain that access depends on the signed-in role:

- **Staff:** can review inventory and reduce stock; prices and sales are not visible.
- **Admin/Owner:** can record and view sales, manage inventory, and access administrative features.

Do not dwell on implementation details such as table names or PHP code unless the client asks.

### 3. Show the Admin/Owner overview (2 minutes)

Sign in as Admin/Owner and show:

1. Dashboard sales and inventory summaries, including the larger welcome heading and **Dashboard (Admin)** navigation label.
2. Low-stock indicators.
3. Inventory and staff-management areas, if relevant to the client.
4. Sales, including recording a sale and reviewing all sales in history.

If showing sale correction or void/delete controls, explain that these are administrative actions and should be used with care because they affect records and may restore stock.

### 4. Show the Staff inventory workflow (3–4 minutes)

Sign in as Staff and demonstrate:

1. Staff Dashboard shows active products and low-stock alerts only.
2. Inventory hides prices and provides a **Reduce Stock** action.
3. Reduce a demo product by a safe amount and show the updated stock.
4. Open Notifications and show low-stock/out-of-stock alerts only.

Explain that stock cannot be reduced below zero. Staff cannot access Sales; only Admin/Owner can record or view sales.

### 5. Show inventory and reporting (2–3 minutes)

Show how product stock and low-stock status can be reviewed. If time permits, open the Admin reports or analytics and explain the date-range summaries and available export/print options.

Clarify that browser printing provides the current PDF workflow, and downloaded spreadsheet files are export formats rather than a live spreadsheet integration.

### 6. Close and collect feedback (1–2 minutes)

Ask focused questions:

- Does the staff inventory workflow match how staff currently work?
- Are the inventory details and low-stock warnings useful?
- Which sales or inventory reports matter most?
- Are there approval or audit steps that should be added?
- What should be prioritized before deployment?

Record requested changes and confirm which are requirements versus future enhancements.

## Key points to communicate

- Sales are recorded and viewed only by Admin/Owner accounts.
- Staff sees no sales totals/history or inventory prices, and receives only stock alerts.
- A confirmed sale updates stock and creates a receipt/history record.
- Product and staff management are intended for authorized administrators.
- Notifications and reports help users review store activity.
- The application currently contains placeholder business/contact details and sample/demo data. These must be replaced or verified before real operational use.
- Backup/restore is an administrative feature; restoring a backup can replace current data and should not be demonstrated on a live business database.

## Demo safety and recovery

- Use a separate demo database whenever possible.
- Take a fresh backup before any presentation that modifies data.
- Write down which demo sale was created so it can be identified afterward.
- If a sale must be reversed, use the application's authorized correction/void process and verify stock afterward; do not directly delete database rows during the presentation.
- Never demonstrate destructive actions on production data.
- Do not promise that a feature is complete if it has not been verified. Note the request and follow up after confirming scope and feasibility.

## Suggested closing

> “That concludes the current workflow demonstration. We’ll use your feedback to confirm the required changes and priorities before preparing the system for real business use.”
