import 'package:flutter/material.dart';
import 'package:charts_flutter/flutter.dart' as charts;

class ReportsView extends StatelessWidget {
  const ReportsView({super.key});

  @override
  Widget build(BuildContext context) {
    final data = [
      _Stat('Jan', 300),
      _Stat('Fév', 500),
      _Stat('Mars', 700),
    ];

    final series = [
      charts.Series<_Stat, String>(
        id: 'Ventes',
        colorFn: (_, __) => charts.MaterialPalette.blue.shadeDefault,
        domainFn: (_Stat stat, _) => stat.mois,
        measureFn: (_Stat stat, _) => stat.total,
        data: data,
      )
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Statistiques')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: charts.BarChart(series, animate: true),
      ),
    );
  }
}

class _Stat {
  final String mois;
  final int total;
  _Stat(this.mois, this.total);
}