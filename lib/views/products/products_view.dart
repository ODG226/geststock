import 'package:flutter/material.dart';
import '../../database/database_helper.dart';
import '../../models/product.dart';

class ProductsView extends StatefulWidget {
  const ProductsView({super.key});

  @override
  State<ProductsView> createState() => _ProductsViewState();
}

class _ProductsViewState extends State<ProductsView> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _qtyCtrl = TextEditingController();
  final _priceCtrl = TextEditingController();
  final db = DatabaseHelper();
  List<Product> _products = [];

  Future<void> _loadProducts() async {
    final data = await db.getProducts();
    setState(() => _products = data);
  }

  Future<void> _addProduct() async {
    if (_formKey.currentState!.validate()) {
      await db.insertProduct(Product(
        name: _nameCtrl.text,
        quantity: int.parse(_qtyCtrl.text),
        price: double.parse(_priceCtrl.text),
      ));
      _nameCtrl.clear();
      _qtyCtrl.clear();
      _priceCtrl.clear();
      _loadProducts();
    }
  }

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Form(
            key: _formKey,
            child: Row(
              children: [
                Expanded(child: TextFormField(controller: _nameCtrl, decoration: const InputDecoration(labelText: 'Nom'), validator: (val) => val!.isEmpty ? 'Nom requis' : null)),
                const SizedBox(width: 10),
                Expanded(child: TextFormField(controller: _qtyCtrl, decoration: const InputDecoration(labelText: 'Qté'), keyboardType: TextInputType.number, validator: (val) => val!.isEmpty ? 'Qté requise' : null)),
                const SizedBox(width: 10),
                Expanded(child: TextFormField(controller: _priceCtrl, decoration: const InputDecoration(labelText: 'Prix'), keyboardType: TextInputType.number, validator: (val) => val!.isEmpty ? 'Prix requis' : null)),
                IconButton(onPressed: _addProduct, icon: const Icon(Icons.add_circle, color: Colors.green))
              ],
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: ListView.builder(
              itemCount: _products.length,
              itemBuilder: (_, i) {
                final p = _products[i];
                return ListTile(
                  title: Text('${p.name} - ${p.quantity} u.'),
                  subtitle: Text('${p.price} FCFA/u'),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      db.deleteProduct(p.id!);
                      _loadProducts();
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
