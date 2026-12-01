# Manual Test Cases – Come N' Meatshop Inventory System

Environment: Laragon (Apache + MySQL), project at `http://localhost/clone/INSY55-System/INSY55%20project%20system/`  
Default demo accounts (from sample data): Admin `admin` / `Admin@123`, Staff `staff` / `Staff@123`

## Authentication & access control
| ID | Test case | Steps | Expected result |
|----|-----------|-------|-----------------|
| TC-01 | Admin login | Open login page, enter Admin credentials, submit | Login succeeds; redirected to dashboard; role identified as Admin; Admin navigation includes Dashboard (Admin) and Sales |
| TC-02 | Staff login | Open login page, enter Staff credentials, submit | Login succeeds; redirected to dashboard; role identified as Staff; navigation says Dashboard and does not include Sales |
| TC-03 | Invalid login | Enter wrong username/password | Login rejected with user-friendly error; no session created |
| TC-04 | Staff trying to access Admin pages | Login as Staff; directly browse to `modules/analytics/index.php`, `modules/users/index.php`, `modules/reports/sales.php`, `modules/backup_restore/index.php`, and Sales pages | Access denied/redirected; Staff cannot view or perform Admin-only actions |

## Inventory
| ID | Test case | Steps | Expected result |
|----|-----------|-------|-----------------|
| TC-05 | Add product | Login as Admin, Inventory → Add Product, configure pack/tray contents where applicable, save | Product created with correct details and conversion settings; stock remains in its selected stock unit |
| TC-06 | Edit product | Open existing product, modify details and packaging conversions, save | Changes persist; the original stock unit remains unchanged |
| TC-07 | Admin inventory privileges | Login as Admin → Inventory; inspect price and use Add Stock and Reduce Stock with a configured unit | Price is visible; converted stock adjustments update stock and record movements in the product stock unit |
| TC-08 | Staff reduces stock | Login as Staff → select product → Reduce Stock, choose a configured unit, enter a valid quantity, submit | Stock decreases by the converted amount; stock movement recorded |
| TC-08a | Staff cannot add stock | Login as Staff and try to open an add-stock URL or submit an inbound adjustment | Staff action is forced to stock reduction; stock cannot increase |
| TC-08b | Staff price visibility | Login as Staff → Inventory | No price column or product prices are shown; only the Reduce Stock inventory action is available |
| TC-08c | Search product | Type in Inventory search; choose a suggestion with mouse or keyboard, then search; also try a custom query | Suggestions filter by product name; choosing one fills the search field; the normal filters and submitted search still work |
| TC-09 | Low-stock alert | Set product stock at/below min level (or add stock down via sale) | Low-stock indicator/notification generated for relevant roles; visible in dashboard/notifications |
| TC-10 | Out-of-stock alert | Set an active product's stock to zero | Out-of-stock indicator/notification is generated and visible in dashboard/notifications |

## Sales
| ID | Test case | Steps | Expected result |
|----|-----------|-------|-----------------|
| TC-11 | Admin records sale | Login as Admin → Sales → Record Sale; search for and choose products from suggestions using mouse and keyboard; add multiple items and select configured sale units | Suggestions filter independently per line; only a chosen product is submitted; units enable correctly and totals scale by the selected unit; staff cannot access the module |
| TC-12 | Review sale before saving | Proceed to review step; use Make Changes and then Confirm & Save | Review screen shows details; sale is not official until Confirm & Save; changes possible before save |
| TC-13 | Stock deduction after sale | Admin completes a sale using a configured pack/tray unit | Product stock decreases by the converted stock-unit quantity; sale/stock movement/receipt recorded |
| TC-14 | Edit sale | Admin edits a sale made with a converted unit and saves | Sale updated; previous stock restored from its saved stock snapshot and new deduction applied correctly |
| TC-15 | Void sale | Admin voids a completed/edited sale with reason | Sale status becomes Voided; stock restored; payment/status updated; activity/notification recorded |
| TC-16 | Delete sale | Admin deletes a completed/edited sale | Sale marked Deleted (or removed per implementation); stock restored; activity/notification recorded |
| TC-17 | Stock restoration after void/delete | Compare stock before and after void/delete for a converted-unit sale | Stock levels return to the exact previous values using saved stock-unit snapshots |
| TC-18 | Insufficient stock prevention | Attempt to sell more than available stock | System blocks/alerts; sale not saved with invalid quantities |
| TC-32 | Admin Sales access | Login as Admin/Owner → open Sales | Record Sale and Sales History are available |
| TC-33 | Staff direct Sales access | Login as Staff; open Sales and directly browse to `modules/sales/create.php`, `history.php`, and `receipt.php` | Staff is redirected/denied; no sales data is visible and no sale can be recorded |
| TC-34 | Admin views sales history | Login as Admin/Owner → Sales → Sales History | Sales are visible without cashier filter or cashier column; receipt, status, and date filters still work |
| TC-35 | Staff dashboard content | Login as Staff → Dashboard | Only Active Products, Low Stock Items, and the low-stock item list are shown; sales totals/history and inventory value are absent |
| TC-36 | Staff notification scope | Login as Staff → Notifications; trigger low-stock, out-of-stock, sale, user, and backup events | Staff sees only low-stock and out-of-stock notifications; other event types do not appear in the list or unread count |
| TC-37 | Admin notification scope | Login as Admin/Owner → Notifications; trigger the same events | Admin/Owner continues to receive all notification types; sale-recorded notifications do not name a recorder |
| TC-38 | Stock reduction boundary | Reduce stock by more than the available amount as Staff or Admin | Adjustment is rejected; quantity remains unchanged and cannot become negative |
| TC-39 | Converted-unit reporting | Record a sale in a configured pack/tray unit and view Sales Report and Analytics | Product quantities are shown in the saved stock unit; category analytics count line items rather than mixing units |

## Reports (Admin)
| ID | Test case | Steps | Expected result |
|----|-----------|-------|-----------------|
| TC-19 | Generate sales report | Admin → Reports → Sales, select date range/grouping, generate | On-screen summary, by product/staff, trends shown; print/Save-as-PDF works; CSV/Excel downloads generated (no payment-method filter) |
| TC-20 | Generate inventory report | Admin → Reports → Inventory, generate/download | Current inventory, low/out-of-stock alerts, movements, categories, archived items shown; print/Save-as-PDF and CSV/Excel downloads work |

## Users (Admin)
| ID | Test case | Steps | Expected result |
|----|-----------|-------|-----------------|
| TC-21 | Create Staff account | Admin → Users → Add, enter staff details, save | Staff account created (no phpMyAdmin needed); can log in with assigned credentials |
| TC-22 | Edit Staff account | Admin edits staff profile/status/details | Updates saved and reflected; notifications/logs as applicable |
| TC-23 | Delete Staff account | Admin deletes/removes a staff account (with confirmation) | Account removed/deactivated per implementation; cannot access system as that user |

## Notifications
| ID | Test case | Steps | Expected result |
|----|-----------|-------|-----------------|
| TC-24 | Receive notification | Trigger events (low stock, sale recorded, backup, etc.) | In-app notification appears for appropriate role/user |
| TC-25 | Mark notification as read | Open notifications, mark one/all as read | Read state updates; unread count/badges update |
| TC-26 | Clear notification | Clear a read/unread notification or clear read notifications | Cleared items removed from active list/history view as designed |

## Backup & Restore (Admin)
| ID | Test case | Steps | Expected result |
|----|-----------|-------|-----------------|
| TC-27 | Backup database | Admin → Backup & Restore → Create backup | SQL backup file generated/downloaded (mysqldump or PHP fallback); history recorded; notification/log created |
| TC-28 | Restore full database | Upload valid full SQL backup, confirm warnings, restore | Validation passes; safety backup attempted (if enabled); full restore completes; data reflects backup state |
| TC-29 | Restore selected table | Upload valid backup, choose selected tables mode, pick tables, restore | Only selected table statements executed; other data unchanged as expected |

## Settings & session
| ID | Test case | Steps | Expected result |
|----|-----------|-------|-----------------|
| TC-30 | Edit profile | User → Settings/Profile, update allowed fields/password, save | Profile updated successfully; changes persist |
| TC-31 | Logout | Click Logout | Session ended; redirected to login; protected pages inaccessible without login |

## Additional checks (recommended)
- **Language switch:** toggle English/Filipino and verify labels/text update where translated.
- **Receipt printing:** open a receipt and use browser Print → Save as PDF; placeholder branding visible.
- **Role-specific notifications:** confirm Staff and Admin receive only relevant alerts.
- **CSRF/validation:** submit forms with missing/invalid data; expect validation errors and no unsafe state changes.
- **Python scripts:** run `backup_validator.py` on a known-good and a malformed file; generate sample/sales/inventory reports with valid DB credentials.
