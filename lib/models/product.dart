class Product {
  Product({
    required this.id,
    required this.name,
    required this.hsn,
    required this.sku,
    required this.mrp,
    required this.salePrice,
    required this.gstRate,
    required this.stockQty,
  });

  final String id;
  final String name;
  final String hsn;
  final String sku;
  final double mrp;
  final double salePrice;
  final double gstRate;
  final double stockQty;

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'hsn': hsn,
        'sku': sku,
        'mrp': mrp,
        'salePrice': salePrice,
        'gstRate': gstRate,
        'stockQty': stockQty,
      };

  factory Product.fromMap(Map<String, dynamic> map) => Product(
        id: map['id'] as String,
        name: map['name'] as String,
        hsn: map['hsn'] as String,
        sku: map['sku'] as String,
        mrp: (map['mrp'] as num).toDouble(),
        salePrice: (map['salePrice'] as num).toDouble(),
        gstRate: (map['gstRate'] as num).toDouble(),
        stockQty: (map['stockQty'] as num).toDouble(),
      );
}
