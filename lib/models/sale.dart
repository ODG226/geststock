class Sale {
  final int? id;
  final int clientId;
  final int productId;
  final int quantity;
  final double total;

  Sale({this.id, required this.clientId, required this.productId, required this.quantity, required this.total});

  Map<String, dynamic> toMap() => {
        'id': id,
        'clientId': clientId,
        'productId': productId,
        'quantity': quantity,
        'total': total,
      };

  factory Sale.fromMap(Map<String, dynamic> map) => Sale(
        id: map['id'],
        clientId: map['clientId'],
        productId: map['productId'],
        quantity: map['quantity'],
        total: map['total'],
      );
}