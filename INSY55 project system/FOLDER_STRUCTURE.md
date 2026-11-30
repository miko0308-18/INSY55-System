# Folder Structure

This document describes the files and folders in the `INSY55 project system` application.

```text
INSY55 project system/
├── api/                         # Same-origin JSON API endpoints
│   ├── auth/
│   │   ├── _bootstrap.php       # API response, request, authentication, and CSRF helpers
│   │   ├── csrf.php             # Starts/reuses the session and returns a CSRF token
│   │   ├── login.php            # Authenticates credentials and creates the session
│   │   ├── logout.php           # Validates CSRF and ends the session
│   │   └── session.php          # Validates the session and returns current user details
│   ├── .gitkeep                 # Keeps the API directory in source control
│   └── README.md                # API endpoint reference and usage notes
├── assets/                      # Browser-facing styles, scripts, images, and translations
│   ├── css/
│   │   ├── app.css              # Shared application layout and component styles
│   │   └── login.css            # Login page styles
│   ├── images/
│   │   ├── login/
│   │   │   ├── comenmeatslogo.png # Logo used on the login page
│   │   │   ├── eye-close.svg     # Password-hidden icon
│   │   │   └── eye-open.svg      # Password-visible icon
│   │   ├── placeholders/
│   │   │   ├── avatar-placeholder.svg # Fallback profile image
│   │   │   ├── logo_pic.png           # Additional logo placeholder image
│   │   │   └── product-placeholder.svg # Fallback product image
│   │   └── products/             # Product photos used by inventory records
│   │       ├── Beef_Brisket.png
│   │       ├── Beef_Liver.png
│   │       ├── Beef_ShortRibs.png
│   │       ├── Chicken_Breast.png
│   │       ├── Chicken_Thigh.png
│   │       ├── Chicken_Wings.png
│   │       ├── Pork_BellySlab.png
│   │       ├── Pork_Chop.png
│   │       ├── Pork_Kasim.png
│   │       ├── Processed_BeefTapa.png
│   │       ├── Processed_ChickenLongganisa.png
│   │       └── Processed_PorkTocino.png
│   ├── js/
│   │   ├── app.js               # Shared browser interactions and UI behavior
│   │   └── sales.js             # Sale form line-item and total calculations
│   └── lang/
│       ├── en.php               # English translations
│       └── fil.php              # Filipino translations
├── config/                      # Application and runtime configuration
│   ├── app.php                  # App name, base URL, and business settings
│   ├── constants.php            # Role, status, and other shared constants
│   ├── database.php             # Database connection settings
│   └── session.php              # PHP session configuration
├── database/                    # Database setup scripts
│   ├── come_n_meatshop_db_sample_data.sql # Sample records for a fresh database
│   └── come_n_meatshop_db_schema.sql      # Database tables and schema
├── docs/                        # Project and testing documentation
│   ├── MANUAL_TEST_CASES.md     # Manual application test scenarios
│   └── PROJECT_DOCUMENTATION.md # Project features and technical notes
├── includes/                    # Shared PHP bootstrap, templates, and helpers
│   ├── auth_check.php           # Login and role access guards
│   ├── bootstrap.php            # Loads configuration, session, and core helpers
│   ├── csrf.php                 # CSRF token generation and validation
│   ├── db.php                   # Creates and provides the database connection
│   ├── flash.php                # One-time success and error messages
│   ├── footer.php               # Shared page footer and script includes
│   ├── functions.php            # General-purpose application helpers
│   ├── header.php               # Shared page header and document opening markup
│   ├── lang.php                 # Translation lookup and language selection helpers
│   ├── notifications_helper.php # Creates and retrieves in-app notifications
│   └── sidebar.php              # Shared navigation menu
├── modules/                     # Application feature pages and actions
│   ├── analytics/               # Sales and inventory analytics
│   │   └── index.php            # Analytics summaries, charts, and comparisons
│   ├── auth/                    # Web login and logout
│   │   ├── .gitkeep             # Keeps the authentication directory in source control
│   │   ├── auth_service.php     # Credential verification and session lifecycle helpers
│   │   ├── login.php            # Web login page and request handling
│   │   └── logout.php           # Ends the current web session
│   ├── backup_restore/          # Database backup and restore workflows
│   │   ├── actions.php          # Handles backup creation and restore submissions
│   │   ├── backup_helper.php    # Exports, validates, and restores SQL backups
│   │   ├── download.php         # Sends a stored backup file to an administrator
│   │   └── index.php            # Backup/restore form and backup history
│   ├── dashboard/
│   │   └── index.php            # Sales, stock, and inventory overview
│   ├── inventory/               # Product and stock management
│   │   ├── actions.php          # Product archive, restore, and delete actions
│   │   ├── form.php             # Add and edit product details
│   │   ├── index.php            # Product list, search, filters, and stock status
│   │   └── stock.php            # Records stock additions or adjustments
│   ├── notifications/           # In-app notification management
│   │   ├── actions.php          # Marks or clears notifications
│   │   ├── index.php            # Notification list and filters
│   │   └── open.php             # Opens a notification's linked destination
│   ├── reports/                 # Printable and downloadable reports
│   │   ├── inventory.php        # Inventory and stock report
│   │   └── sales.php            # Sales report and product breakdown
│   ├── sales/                   # Sale recording and history
│   │   ├── actions.php          # Voids or deletes sales
│   │   ├── create.php           # Records or edits a sale
│   │   ├── history.php          # Searches and filters past sales
│   │   ├── index.php            # Sales module landing page
│   │   ├── receipt.php          # Displays and prints a sale receipt
│   │   ├── review.php           # Reviews a sale before saving
│   │   └── sales_helper.php     # Sale totals, item parsing, stock, and persistence helpers
│   ├── settings/                # Personal settings
│   │   ├── profile.php          # Updates the signed-in user's profile
│   │   └── set_language.php     # Changes the current language preference
│   └── users/                   # Staff account administration
│       ├── actions.php          # Archives, restores, or deletes staff accounts
│       ├── form.php             # Adds and edits staff accounts
│       └── index.php            # Staff account list and search
├── python/                      # Python support and report utilities
│   ├── __pycache__/             # Generated Python bytecode cache
│   │   ├── backup_validator.cpython-315.pyc
│   │   ├── generate_inventory_report.cpython-315.pyc
│   │   ├── generate_sample_data.cpython-315.pyc
│   │   └── generate_sales_report.cpython-315.pyc
│   ├── backup_validator.py      # Checks SQL backup files before restore
│   ├── generate_inventory_report.py # Generates an inventory report
│   ├── generate_sample_data.py  # Generates sample application data
│   ├── generate_sales_report.py # Generates a sales report
│   └── requirements.txt         # Python utility dependencies
├── uploads/                     # Runtime-stored files
│   ├── backups/                 # Generated database backup files
│   ├── products/                # Uploaded product images
│   └── receipts/                # Uploaded or generated receipt files
├── FOLDER_STRUCTURE.md          # This folder and file reference
├── index.php                    # Main entry point; routes based on login state
├── login.php                    # Backward-compatible login entry point
├── logout.php                   # Backward-compatible logout entry point
├── README.md                    # Project overview and setup summary
└── SETUP_INSTRUCTIONS.md        # Detailed installation instructions
```
