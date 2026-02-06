class InvoiceItem {
  InvoiceItem({
    required this.productId,
    required this.productName,
    required this.hsn,
    required this.quantity,
    required this.unitPrice,
    required this.gstRate,
  });

  final String productId;
  final String productName;
  final String hsn;
  final double quantity;
  final double unitPrice;
  final double gstRate;

  double get lineAmount => quantity * unitPrice;
  double get gstAmount => lineAmount * (gstRate / 100);
  double get lineTotal => lineAmount + gstAmount;

  Map<String, dynamic> toMap() => {
        'productId': productId,
        'productName': productName,
        'hsn': hsn,
        'quantity': quantity,
        'unitPrice': unitPrice,
        'gstRate': gstRate,
      };

  factory InvoiceItem.fromMap(Map<String, dynamic> map) => InvoiceItem(
        productId: map['productId'] as String,
        productName: map['productName'] as String,
        hsn: map['hsn'] as String,
        quantity: (map['quantity'] as num).toDouble(),
        unitPrice: (map['unitPrice'] as num).toDouble(),
        gstRate: (map['gstRate'] as num).toDouble(),
      );
}

class Invoice {
  Invoice({
    required this.id,
    required this.invoiceNumber,
    required this.createdAt,
    required this.customerName,
    required this.customerPhone,
    required this.items,
    required this.paymentMethod,
  });

  final String id;
  final String invoiceNumber;
  final DateTime createdAt;
  final String customerName;
  final String customerPhone;
  final List<InvoiceItem> items;
  final String paymentMethod;

  double get subtotal => items.fold(0, (sum, item) => sum + item.lineAmount);
  double get totalGst => items.fold(0, (sum, item) => sum + item.gstAmount);
  double get grandTotal => subtotal + totalGst;

  Map<String, dynamic> toMap() => {
        'id': id,
        'invoiceNumber': invoiceNumber,
        'createdAt': createdAt.toIso8601String(),
        'customerName': customerName,
        'customerPhone': customerPhone,
        'items': items.map((item) => item.toMap()).toList(),
        'paymentMethod': paymentMethod,
      };

  factory Invoice.fromMap(Map<String, dynamic> map) => Invoice(
        id: map['id'] as String,
        invoiceNumber: map['invoiceNumber'] as String,
        createdAt: DateTime.parse(map['createdAt'] as String),
        customerName: map['customerName'] as String,
        customerPhone: map['customerPhone'] as String,
        items: (map['items'] as List<dynamic>)
            .map((item) => InvoiceItem.fromMap(item as Map<String, dynamic>))
            .toList(),
        paymentMethod: map['paymentMethod'] as String,
      );
}
