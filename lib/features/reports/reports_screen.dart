import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../app/app.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = BillingScope.of(context);
    final currency = NumberFormat.currency(locale: 'en_IN', symbol: '₹');

    final totalSales = controller.invoices.fold<double>(
      0,
      (sum, invoice) => sum + invoice.grandTotal,
    );
    final totalGst = controller.invoices.fold<double>(
      0,
      (sum, invoice) => sum + invoice.totalGst,
    );
    final totalBills = controller.invoices.length;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Business reports',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _ReportCard(title: 'Total Sales', value: currency.format(totalSales), subtitle: 'Offline synced'),
                _ReportCard(title: 'GST Liability', value: currency.format(totalGst), subtitle: 'GST-ready'),
                _ReportCard(title: 'Bills', value: totalBills.toString(), subtitle: 'Total invoices'),
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              'GST breakup (HSN summary)',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: controller.invoices.length,
                itemBuilder: (context, index) {
                  final invoice = controller.invoices[index];
                  return Card(
                    child: ListTile(
                      leading: const Icon(Icons.summarize_outlined),
                      title: Text(invoice.invoiceNumber),
                      subtitle: Text('${invoice.items.length} items • ${invoice.paymentMethod}'),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(currency.format(invoice.grandTotal)),
                          Text('GST ${currency.format(invoice.totalGst)}', style: const TextStyle(fontSize: 12)),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReportCard extends StatelessWidget {
  const _ReportCard({
    required this.title,
    required this.value,
    required this.subtitle,
  });

  final String title;
  final String value;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 190,
      child: Card(
        elevation: 0,
        color: Theme.of(context).colorScheme.surfaceVariant,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              Text(subtitle, style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant)),
            ],
          ),
        ),
      ),
    );
  }
}
