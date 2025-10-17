class Client {
  final int? id;
  final String name;
  final String email;
  final String contact;

  Client({this.id, required this.name, required this.email, required this.contact});

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'email': email, // Assuming 'contact' is an email or phone number
        'contact': contact,
      };

  factory Client.fromMap(Map<String, dynamic> map) => Client(
        id: map['id'],
        name: map['name'],
        email: map['email'],
        contact: map['contact'],
      );
}