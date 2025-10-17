import 'package:flutter/material.dart';
import 'package:geststock/views/clients/clients_view.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ERP Demo',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const ClientsView(),
    );
  }
}