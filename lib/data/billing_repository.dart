import 'package:sembast/sembast.dart';

import '../models/invoice.dart';
import '../models/product.dart';
import 'local_database.dart';

class BillingRepository {
  BillingRepository(this._db);

  final LocalDatabase _db;

  final StoreRef<String, Map<String, dynamic>> _productStore =
      stringMapStoreFactory.store('products');
  final StoreRef<String, Map<String, dynamic>> _invoiceStore =
      stringMapStoreFactory.store('invoices');

  Future<void> upsertProduct(Product product) async {
    final db = await _db.database;
    await _productStore.record(product.id).put(db, product.toMap());
  }

  Future<List<Product>> fetchProducts() async {
    final db = await _db.database;
    final records = await _productStore.find(db);
    return records.map((snapshot) => Product.fromMap(snapshot.value)).toList();
  }

  Future<void> saveInvoice(Invoice invoice) async {
    final db = await _db.database;
    await _invoiceStore.record(invoice.id).put(db, invoice.toMap());
  }

  Future<List<Invoice>> fetchInvoices() async {
    final db = await _db.database;
    final records = await _invoiceStore.find(db, finder: Finder(sortOrders: [SortOrder('createdAt', false)]));
    return records.map((snapshot) => Invoice.fromMap(snapshot.value)).toList();
  }
}
