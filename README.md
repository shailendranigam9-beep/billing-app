# GST-ready Billing & Accounting App (India)

This repository contains a Flutter-first, offline-ready mobile app concept for Indian retailers. The product blends **fast POS billing** with **advanced business reporting**, inspired by Billing Fast + Vyapar workflows.

## Product Goals
- **Offline-first** billing with fast checkout and smart sync when online.
- **GST-ready** invoices with HSN/SAC catalog and return prep.
- **Small-shop optimized UX**: large tap targets, minimal steps, quick actions.
- **Android-first** with optional Web dashboard using the same Flutter codebase.

## Architecture Overview
### Mobile App (Flutter)
- **POS Flow**
  - Barcode scan, quick add, and customer lookup.
  - Instant cart totals and GST breakdowns.
- **Inventory & Catalog**
  - HSN/SAC mapping, GST slabs, supplier pricing.
  - Low stock alerts and fast-mover insights.
- **Reports**
  - Daily sales, payment split, GST return prep.
  - Profit & loss by category, supplier, and SKU.
- **Settings & Compliance**
  - Store profile, invoice series, GSTIN configuration.
  - Roles & permissions for cashier/manager.

### Offline-first Sync Strategy
- Local data storage backed by SQLite or Hive.
- **Queued mutations** stored locally, sent when online.
- **Conflict resolution** using timestamp + last-writer wins with audit trail.

### Optional Web Dashboard
- Flutter Web for owner-level dashboards.
- Live sync to the same backend for multi-store oversight.

## Getting Started
1. Ensure Flutter SDK is installed.
2. Run `flutter pub get`.
3. Launch with `flutter run` (Android) or `flutter run -d chrome` (Web).

## Next Steps
- Wire up persistence (e.g., Drift + SQLite) for offline data.
- Add barcode scanner + Bluetooth printer plugins.
- Implement GST invoice printing formats.
