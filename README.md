# GST-ready Billing & Accounting App (Flutter)

An offline-first, GST-compliant billing app for Indian retailers with fast POS billing and advanced business reports. Android is the primary target, with a web dashboard that can be enabled via Flutter web builds.

## Product goals
- **Fast POS**: minimal taps to add items, apply GST, and close bills.
- **GST-ready**: HSN/SAC, GST rate selection, and tax breakup at invoice + report level.
- **Offline-first**: every bill saved locally; sync can run when connectivity is available.
- **Small retail optimized**: works well for kirana, pharmacy, electronics, and apparel.

## Architecture overview
- **Presentation**: Flutter UI with a bottom navigation shell (Dashboard, POS, Reports, Settings).
- **State**: `BillingController` as a single source of truth for catalog and invoices.
- **Data**: `sembast` for a local embedded database that works on Android and Web.
- **Domain**: Invoice and product models include GST fields and calculated totals.

```
lib/
  app/                 # App shell + controller
  data/                # Local database + repository
  features/            # UI modules (dashboard, POS, reports, settings)
  models/              # Domain models with GST calculations
```

## GST features included
- HSN code per item
- GST rate per item
- Line-level tax calculation (line amount + GST amount)
- Invoice totals: subtotal, GST, grand total
- Report summary for GST liability

## Offline-first strategy
- Local persistence via `sembast`.
- UI loads from local storage on startup.
- Sample data load for demo usage (Settings → Catalog utilities).

## Web dashboard (optional)
- The UI is Flutter web-ready because `sembast_web` is included.
- Run: `flutter run -d chrome` to preview the dashboard.

## Next steps
- Add customer ledger + supplier payments
- Barcode scan + product search
- GSTR export (JSON/Excel)
- Role-based access and multi-store
