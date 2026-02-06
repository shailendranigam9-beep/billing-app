import 'package:flutter/material.dart';

import '../../app/app.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = BillingScope.of(context);
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Business settings',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          ListTile(
            leading: const Icon(Icons.storefront_outlined),
            title: const Text('Store profile'),
            subtitle: const Text('GSTIN, address, invoice template'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.cloud_sync_outlined),
            title: const Text('Offline-first sync'),
            subtitle: const Text('All invoices are saved locally and can sync when online.'),
            trailing: const Icon(Icons.check_circle_outline, color: Colors.green),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.inventory_2_outlined),
            title: const Text('Catalog utilities'),
            subtitle: const Text('Add sample catalog for quick demo'),
            trailing: FilledButton(
              onPressed: () => controller.addSampleCatalog(),
              child: const Text('Load sample'),
            ),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.receipt_long_outlined),
            title: const Text('GST reports'),
            subtitle: const Text('Auto HSN summary + GSTR-ready export'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
