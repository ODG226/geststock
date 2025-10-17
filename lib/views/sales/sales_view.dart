import 'package:flutter/material.dart';

class SalesView extends StatefulWidget {
  const SalesView({super.key});

  @override
  State<SalesView> createState() => _SalesViewState();
}

class _SalesViewState extends State<SalesView> {
  final TextEditingController _clientController = TextEditingController();
  final TextEditingController _produitController = TextEditingController();
  final TextEditingController _quantiteController = TextEditingController();
  final TextEditingController _prixController = TextEditingController();

  final List<Map<String, dynamic>> _ventes = [];

  void _ajouterVente() {
    final vente = {
      'client': _clientController.text,
      'produit': _produitController.text,
      'quantite': int.tryParse(_quantiteController.text) ?? 0,
      'prix': double.tryParse(_prixController.text) ?? 0.0,
    };
    setState(() => _ventes.add(vente));

    _clientController.clear();
    _produitController.clear();
    _quantiteController.clear();
    _prixController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ventes')),
      body: Column(
        children: [
          TextField(controller: _clientController, decoration: const InputDecoration(labelText: 'Client')),
          TextField(controller: _produitController, decoration: const InputDecoration(labelText: 'Produit')),
          TextField(controller: _quantiteController, decoration: const InputDecoration(labelText: 'Quantité'), keyboardType: TextInputType.number),
          TextField(controller: _prixController, decoration: const InputDecoration(labelText: 'Prix unitaire'), keyboardType: TextInputType.number),
          ElevatedButton(onPressed: _ajouterVente, child: const Text('Ajouter Vente')),
          Expanded(
            child: ListView.builder(
              itemCount: _ventes.length,
              itemBuilder: (context, index) {
                final v = _ventes[index];
                return ListTile(
                  title: Text('${v['produit']} - ${v['client']}'),
                  subtitle: Text('Qté: ${v['quantite']}, Total: ${(v['quantite'] * v['prix']).toStringAsFixed(2)}'),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}