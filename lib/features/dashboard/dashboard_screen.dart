import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../app/app.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = BillingScope.of(context);
    final currency = NumberFormat.currency(locale: 'en_IN', symbol: '₹');
    final todayInvoices = controller.invoices.where((invoice) {
      final now = DateTime.now();
      return invoice.createdAt.year == now.year &&
          invoice.createdAt.month == now.month &&
          invoice.createdAt.day == now.day;
    }).toList();

    final todaySales = todayInvoices.fold<double>(
      0,
      (sum, invoice) => sum + invoice.grandTotal,
    );

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Today at a glance',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _MetricCard(
                  title: 'Sales',
                  value: currency.format(todaySales),
                  subtitle: '${todayInvoices.length} bills',
                ),
                _MetricCard(
                  title: 'GST Collected',
                  value: currency.format(
                    todayInvoices.fold(0, (sum, invoice) => sum + invoice.totalGst),
                  ),
                  subtitle: 'Auto GST breakup',
                ),
                _MetricCard(
                  title: 'Stock Alerts',
                  value: controller.products.where((p) => p.stockQty < 10).length.toString(),
                  subtitle: 'Items below 10 units',
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              'Recent invoices',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.separated(
                itemCount: controller.invoices.length,
                separatorBuilder: (_, __) => const Divider(),
                itemBuilder: (context, index) {
                  final invoice = controller.invoices[index];
                  return ListTile(
                    leading: const Icon(Icons.receipt_long_outlined),
                    title: Text(invoice.invoiceNumber),
                    subtitle: Text('${invoice.customerName} • ${DateFormat('dd MMM, hh:mm a').format(invoice.createdAt)}'),
                    trailing: Text(currency.format(invoice.grandTotal)),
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

class _MetricCard extends StatelessWidget {
  const _MetricCard({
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
      width: 180,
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
