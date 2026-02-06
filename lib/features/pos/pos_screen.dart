import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../app/app.dart';
import '../../models/invoice.dart';

class PosScreen extends StatefulWidget {
  const PosScreen({super.key});

  @override
  State<PosScreen> createState() => _PosScreenState();
}

class _PosScreenState extends State<PosScreen> {
  final _customerController = TextEditingController(text: 'Walk-in Customer');
  final _phoneController = TextEditingController();
  final Map<String, double> _quantities = {};
  String _paymentMethod = 'UPI';

  @override
  void dispose() {
    _customerController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = BillingScope.of(context);
    final currency = NumberFormat.currency(locale: 'en_IN', symbol: '₹');
    final products = controller.products;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _customerController,
                    decoration: const InputDecoration(labelText: 'Customer name'),
                  ),
                ),
                const SizedBox(width: 12),
                SizedBox(
                  width: 160,
                  child: TextField(
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(labelText: 'Phone'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: products.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text('Load sample catalog to start billing.'),
                          const SizedBox(height: 12),
                          FilledButton.icon(
                            onPressed: () => controller.addSampleCatalog(),
                            icon: const Icon(Icons.playlist_add),
                            label: const Text('Add sample items'),
                          ),
                        ],
                      ),
                    )
                  : ListView.separated(
                      itemCount: products.length,
                      separatorBuilder: (_, __) => const Divider(),
                      itemBuilder: (context, index) {
                        final product = products[index];
                        final quantity = _quantities[product.id] ?? 0;
                        return ListTile(
                          title: Text(product.name),
                          subtitle: Text('HSN ${product.hsn} • GST ${product.gstRate}%'),
                          trailing: SizedBox(
                            width: 180,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                IconButton(
                                  onPressed: quantity > 0
                                      ? () => setState(() => _quantities[product.id] = quantity - 1)
                                      : null,
                                  icon: const Icon(Icons.remove_circle_outline),
                                ),
                                Text(quantity.toStringAsFixed(0)),
                                IconButton(
                                  onPressed: () => setState(() => _quantities[product.id] = quantity + 1),
                                  icon: const Icon(Icons.add_circle_outline),
                                ),
                                const SizedBox(width: 12),
                                Text(currency.format(product.salePrice)),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Text('Payment'),
                const SizedBox(width: 12),
                DropdownButton<String>(
                  value: _paymentMethod,
                  items: const [
                    DropdownMenuItem(value: 'UPI', child: Text('UPI')),
                    DropdownMenuItem(value: 'Cash', child: Text('Cash')),
                    DropdownMenuItem(value: 'Card', child: Text('Card')),
                  ],
                  onChanged: (value) => setState(() => _paymentMethod = value ?? 'UPI'),
                ),
                const Spacer(),
                FilledButton.icon(
                  onPressed: products.isEmpty
                      ? null
                      : () async {
                          final items = products
                              .where((product) => (_quantities[product.id] ?? 0) > 0)
                              .map(
                                (product) => InvoiceItem(
                                  productId: product.id,
                                  productName: product.name,
                                  hsn: product.hsn,
                                  quantity: _quantities[product.id] ?? 0,
                                  unitPrice: product.salePrice,
                                  gstRate: product.gstRate,
                                ),
                              )
                              .toList();

                          if (items.isEmpty) {
                            return;
                          }

                          await controller.createInvoice(
                            customerName: _customerController.text.trim().isEmpty
                                ? 'Walk-in Customer'
                                : _customerController.text.trim(),
                            customerPhone: _phoneController.text.trim(),
                            items: items,
                            paymentMethod: _paymentMethod,
                          );

                          setState(() => _quantities.clear());

                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Invoice saved locally.')),
                            );
                          }
                        },
                  icon: const Icon(Icons.receipt_long),
                  label: const Text('Save Invoice'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
