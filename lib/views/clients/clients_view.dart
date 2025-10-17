import 'package:flutter/material.dart';
import '../../models/client.dart';
import '../../services/db_service.dart';

class ClientsView extends StatefulWidget {
  const ClientsView({super.key});

  @override
  State<ClientsView> createState() => _ClientsViewState();
}

class _ClientsViewState extends State<ClientsView> {
  final _nomController = TextEditingController();
  final _emailController = TextEditingController();
  List<Client> _clients = [];

  @override
  void initState() {
    super.initState();
    _loadClients();
  }

  Future<void> _loadClients() async {
    final clients = await DBService.getClients();
    setState(() => _clients = clients);
  }

  Future<void> _addClient() async {
    final client = Client(
      name: _nomController.text,
      email: _emailController.text,
      contact: '', // Provide an appropriate value or use another controller if needed
    );
    await DBService.insertClient(client);
    _nomController.clear();
    _emailController.clear();
    _loadClients();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Clients")),
      body: Column(
        children: [
          TextField(controller: _nomController, decoration: const InputDecoration(labelText: "Nom")),
          TextField(controller: _emailController, decoration: const InputDecoration(labelText: "Email")),
          ElevatedButton(onPressed: _addClient, child: const Text("Ajouter")),
          Expanded(
            child: ListView.builder(
              itemCount: _clients.length,
              itemBuilder: (context, index) => ListTile(
                title: Text(_clients[index].name),
                subtitle: Text(_clients[index].email),
              ),
            ),
          )
        ],
      ),
    );
  }
}