import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

void main() {
  runApp(const BillingApp());
}

class BillingApp extends StatelessWidget {
  const BillingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Vyapar + Fast Billing',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0B5FFF)),
        useMaterial3: true,
      ),
      home: const HomeShell(),
    );
  }
}

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  final List<Widget> _tabs = const [
    PosScreen(),
    ReportsScreen(),
    InventoryScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GST Billing & Accounts'),
        actions: [
          IconButton(
            icon: const Icon(Icons.cloud_off),
            onPressed: () {},
            tooltip: 'Offline-first mode enabled',
          ),
          IconButton(
            icon: const Icon(Icons.sync),
            onPressed: () {},
            tooltip: 'Sync when online',
          ),
        ],
      ),
      body: _tabs[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (value) {
          setState(() {
            _index = value;
          });
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.receipt_long), label: 'POS'),
          NavigationDestination(icon: Icon(Icons.analytics), label: 'Reports'),
          NavigationDestination(icon: Icon(Icons.inventory_2), label: 'Inventory'),
          NavigationDestination(icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
    );
  }
}

class PosScreen extends StatelessWidget {
  const PosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _QuickActionsCard(),
        const SizedBox(height: 16),
        const _CartPreview(),
        const SizedBox(height: 16),
        const _BillingSummary(),
      ],
    );
  }
}

class _QuickActionsCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Fast Billing',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _ActionTile(
                  icon: Icons.qr_code_scanner,
                  label: 'Scan Barcode',
                ),
                _ActionTile(
                  icon: Icons.add_circle_outline,
                  label: 'Quick Add Item',
                ),
                _ActionTile(
                  icon: Icons.person_add_alt,
                  label: 'Add Customer',
                ),
                _ActionTile(
                  icon: Icons.payment,
                  label: 'UPI / Cash',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 150,
      child: OutlinedButton.icon(
        onPressed: () {},
        icon: Icon(icon),
        label: Text(label, textAlign: TextAlign.center),
      ),
    );
  }
}

class _CartPreview extends StatelessWidget {
  const _CartPreview();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Current Bill',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            ...List.generate(
              3,
              (index) => ListTile(
                leading: const CircleAvatar(child: Icon(Icons.shopping_basket)),
                title: Text('Item ${index + 1} - 500g Pack'),
                subtitle: const Text('GST 5% · Qty 2'),
                trailing: const Text('₹240'),
              ),
            ),
            const Divider(),
            Align(
              alignment: Alignment.centerRight,
              child: FilledButton(
                onPressed: () {},
                child: const Text('Checkout'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BillingSummary extends StatelessWidget {
  const _BillingSummary();

  @override
  Widget build(BuildContext context) {
    final currency = NumberFormat.currency(locale: 'en_IN', symbol: '₹');

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'GST Summary',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            _SummaryRow(label: 'Taxable Value', value: currency.format(1250)),
            _SummaryRow(label: 'CGST (2.5%)', value: currency.format(31.25)),
            _SummaryRow(label: 'SGST (2.5%)', value: currency.format(31.25)),
            const Divider(),
            _SummaryRow(
              label: 'Total',
              value: currency.format(1312.5),
              isEmphasis: true,
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({required this.label, required this.value, this.isEmphasis = false});

  final String label;
  final String value;
  final bool isEmphasis;

  @override
  Widget build(BuildContext context) {
    final style = isEmphasis
        ? Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)
        : Theme.of(context).textTheme.bodyLarge;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: style),
          Text(value, style: style),
        ],
      ),
    );
  }
}

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        _ReportCard(
          title: 'Daily Sales Snapshot',
          description: 'Track revenue, GST, and payment split at a glance.',
          icon: Icons.timeline,
        ),
        _ReportCard(
          title: 'GST Return Prep (GSTR-1)',
          description: 'Invoice-wise summary with HSN/SAC mapping.',
          icon: Icons.description,
        ),
        _ReportCard(
          title: 'Profit & Loss',
          description: 'Measure margins by category and supplier.',
          icon: Icons.pie_chart,
        ),
        _ReportCard(
          title: 'Low Stock & Fast Movers',
          description: 'Know what to reorder before shelves run empty.',
          icon: Icons.local_shipping,
        ),
      ],
    );
  }
}

class _ReportCard extends StatelessWidget {
  const _ReportCard({required this.title, required this.description, required this.icon});

  final String title;
  final String description;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(child: Icon(icon)),
        title: Text(title),
        subtitle: Text(description),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}

class InventoryScreen extends StatelessWidget {
  const InventoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: ListTile(
            leading: const Icon(Icons.qr_code),
            title: const Text('Smart Stock Lookup'),
            subtitle: const Text('Search by barcode, supplier, or HSN/SAC.'),
            trailing: FilledButton(
              onPressed: () {},
              child: const Text('Search'),
            ),
          ),
        ),
        const SizedBox(height: 12),
        const _InventoryList(),
      ],
    );
  }
}

class _InventoryList extends StatelessWidget {
  const _InventoryList();

  @override
  Widget build(BuildContext context) {
    final items = [
      const InventoryItem(name: 'Premium Tea 250g', stock: 42, hsn: '0902', gst: 5),
      const InventoryItem(name: 'Organic Sugar 1kg', stock: 18, hsn: '1701', gst: 5),
      const InventoryItem(name: 'Premium Cooking Oil 1L', stock: 8, hsn: '1512', gst: 5),
    ];

    return Card(
      child: Column(
        children: items
            .map(
              (item) => ListTile(
                title: Text(item.name),
                subtitle: Text('HSN ${item.hsn} · GST ${item.gst}%'),
                trailing: Text('${item.stock} in stock'),
              ),
            )
            .toList(),
      ),
    );
  }
}

class InventoryItem {
  const InventoryItem({required this.name, required this.stock, required this.hsn, required this.gst});

  final String name;
  final int stock;
  final String hsn;
  final int gst;
}

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Column(
            children: const [
              ListTile(
                leading: Icon(Icons.store),
                title: Text('Store & GST Profile'),
                subtitle: Text('GSTIN, invoice series, and store branding.'),
              ),
              Divider(height: 0),
              ListTile(
                leading: Icon(Icons.print),
                title: Text('Printer & SMS'),
                subtitle: Text('Bluetooth printer, invoice SMS/WhatsApp.'),
              ),
              Divider(height: 0),
              ListTile(
                leading: Icon(Icons.security),
                title: Text('Roles & Permissions'),
                subtitle: Text('Cashier logins and approval workflows.'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Column(
            children: const [
              ListTile(
                leading: Icon(Icons.sync_alt),
                title: Text('Offline Sync Strategy'),
                subtitle: Text('Automatic queueing and conflict resolution.'),
              ),
              Divider(height: 0),
              ListTile(
                leading: Icon(Icons.bar_chart),
                title: Text('Business Goals'),
                subtitle: Text('Set daily targets and alerts.'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
