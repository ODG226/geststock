import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class PdfInvoiceService {
  Future<void> generateInvoice(String clientName, List<Map<String, dynamic>> items) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        build: (context) => pw.Column(
          children: [
            pw.Text('Facture', style: pw.TextStyle(fontSize: 30)),
            pw.Text('Client: $clientName'),
            pw.SizedBox(height: 20),
            // ignore: deprecated_member_use
            pw.Table.fromTextArray(
              headers: ['Produit', 'Quantité', 'Prix', 'Total'],
              data: items
                  .map((item) => [
                        item['name'],
                        item['qty'].toString(),
                        '${item['price']} FCFA',
                        '${item['total']} FCFA',
                      ])
                  .toList(),
            ),
          ],
        ),
      ),
    );

    await Printing.layoutPdf(onLayout: (format) async => pdf.save());
  }
}