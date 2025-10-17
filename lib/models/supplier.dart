class Supplier {
  final int? id;
  final String name;
  final String contact;

  Supplier({this.id, required this.name, required this.contact});

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'contact': contact,
      };

  factory Supplier.fromMap(Map<String, dynamic> map) => Supplier(
        id: map['id'],
        name: map['name'],
        contact: map['contact'],
      );
}