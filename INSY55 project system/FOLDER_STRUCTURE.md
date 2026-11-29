# Folder Structure

This document outlines the current folder and file structure of the `INSY55 project system` application. The sibling `metis-dashboard` folder is not included.

```text
INSY55 project system/
├── api/                         # Same-origin JSON API
│   ├── auth/
│   │   ├── _bootstrap.php       # API response, request, and CSRF helpers
│   │   ├── csrf.php             # Issue a session CSRF token
│   │   ├── login.php            # Create the existing PHP user session
│   │   ├── logout.php           # End the existing PHP user session
│   │   └── session.php          # Check and refresh the current session
│   ├── .gitkeep
│   └── README.md
├── assets/                      # Static assets
│   ├── css/
│   │   ├── app.css              # Main application stylesheet
│   │   └── login.css            # Custom login form stylesheet
│   ├── images/
│   │   ├── icons/
│   │   │   └── .gitkeep
│   │   ├── login/
│   │   │   ├── comenmeatslogo.png # Come N' Meatshop logo
│   │   │   ├── eye-close.svg     # Password hidden icon
│   │   │   └── eye-open.svg      # Password visible icon
│   │   └── placeholders/
│   │       ├── avatar-placeholder.svg
│   │       ├── logo-placeholder.svg
│   │       ├── logo_pic.png
│   │       ├── product-placeholder.svg
│   │       └── receipt-placeholder.svg
│   ├── js/
│   │   ├── app.js               # Main client-side scripts
│   │   └── sales.js             # Sales-related scripts
│   └── lang/
│       ├── en.php               # English language strings
│       └── fil.php              # Filipino language strings
├── config/                      # Application configuration
│   ├── app.php
│   ├── constants.php
│   ├── database.php
│   └── session.php
├── database/                    # Database schema and sample data
│   ├── come_n_meatshop_db_sample_data.sql
│   └── come_n_meatshop_db_schema.sql
├── docs/                        # Project documentation
│   ├── MANUAL_TEST_CASES.md
│   └── PROJECT_DOCUMENTATION.md
├── includes/                    # Shared PHP includes and helpers
│   ├── auth_check.php           # Authentication guard
│   ├── bootstrap.php            # Application bootstrap
│   ├── csrf.php                 # CSRF protection helpers
│   ├── db.php                   # Database connection and helpers
│   ├── flash.php                # Flash message helpers
│   ├── footer.php               # Common footer template
│   ├── functions.php            # General helper functions
│   ├── header.php               # Shared header
│   ├── lang.php                 # Localization helpers
│   ├── notifications_helper.php # Notification helpers
│   └── sidebar.php              # Sidebar layout and template
├── modules/                     # Feature modules
│   ├── analytics/
│   │   └── index.php
│   ├── auth/                    # Web authentication and session service
│   │   ├── .gitkeep
│   │   ├── auth_service.php
│   │   ├── login.php
│   │   └── logout.php
│   ├── backup_restore/
│   │   ├── actions.php
│   │   ├── backup_helper.php
│   │   ├── download.php
│   │   └── index.php
│   ├── dashboard/
│   │   └── index.php
│   ├── inventory/
│   │   ├── actions.php
│   │   ├── form.php
│   │   ├── index.php
│   │   └── stock.php
│   ├── notifications/
│   │   ├── actions.php
│   │   ├── index.php
│   │   └── open.php
│   ├── reports/
│   │   ├── inventory.php
│   │   └── sales.php
│   ├── sales/
│   │   ├── actions.php
│   │   ├── create.php
│   │   ├── history.php
│   │   ├── index.php
│   │   ├── receipt.php
│   │   ├── review.php
│   │   └── sales_helper.php
│   ├── settings/
│   │   ├── profile.php
│   │   └── set_language.php
│   └── users/
│       ├── actions.php
│       ├── form.php
│       └── index.php
├── python/                      # Python utility scripts
│   ├── __pycache__/             # Generated Python bytecode cache
│   │   ├── backup_validator.cpython-315.pyc
│   │   ├── generate_inventory_report.cpython-315.pyc
│   │   ├── generate_sample_data.cpython-315.pyc
│   │   └── generate_sales_report.cpython-315.pyc
│   ├── backup_validator.py
│   ├── generate_inventory_report.py
│   ├── generate_sample_data.py
│   ├── generate_sales_report.py
│   └── requirements.txt
├── uploads/                     # User and system uploaded files
│   ├── backups/
│   ├── products/
│   └── receipts/
├── FOLDER_STRUCTURE.md          # This folder structure reference
├── index.php                    # Entry point; redirects based on login state
├── login.php                    # Backward-compatible login entry point
├── logout.php                   # Backward-compatible logout entry point
├── README.md                    # Project overview
└── SETUP_INSTRUCTIONS.md        # Setup instructions
```
