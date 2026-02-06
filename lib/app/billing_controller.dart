import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';

import '../data/billing_repository.dart';
import '../models/invoice.dart';
import '../models/product.dart';

class BillingController extends ChangeNotifier {
  BillingController(this._repository);

  final BillingRepository _repository;
  final _uuid = const Uuid();

  List<Product> _products = [];
  List<Invoice> _invoices = [];

  List<Product> get products => _products;
  List<Invoice> get invoices => _invoices;

  Future<void> load() async {
    _products = await _repository.fetchProducts();
    _invoices = await _repository.fetchInvoices();
    notifyListeners();
  }

  Future<void> addSampleCatalog() async {
    final sample = <Product>[
      Product(
        id: _uuid.v4(),
        name: 'Amul Milk 500ml',
        hsn: '0401',
        sku: 'AMUL-500',
        mrp: 30,
        salePrice: 28,
        gstRate: 5,
        stockQty: 120,
      ),
      Product(
        id: _uuid.v4(),
        name: 'Aashirvaad Atta 5kg',
        hsn: '1101',
        sku: 'ATTA-5KG',
        mrp: 320,
        salePrice: 310,
        gstRate: 5,
        stockQty: 42,
      ),
      Product(
        id: _uuid.v4(),
        name: 'Colgate Toothpaste 200g',
        hsn: '3306',
        sku: 'COLG-200',
        mrp: 105,
        salePrice: 99,
        gstRate: 18,
        stockQty: 78,
      ),
    ];

    for (final item in sample) {
      await _repository.upsertProduct(item);
    }

    await load();
  }

  Future<void> createInvoice({
    required String customerName,
    required String customerPhone,
    required List<InvoiceItem> items,
    required String paymentMethod,
  }) async {
    final invoice = Invoice(
      id: _uuid.v4(),
      invoiceNumber: 'INV-${DateTime.now().millisecondsSinceEpoch}',
      createdAt: DateTime.now(),
      customerName: customerName,
      customerPhone: customerPhone,
      items: items,
      paymentMethod: paymentMethod,
    );

    await _repository.saveInvoice(invoice);
    await load();
  }
}
