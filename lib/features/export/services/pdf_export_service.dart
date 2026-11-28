import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../../transactions/domain/entities/transaction_entity.dart';

class PdfExportService {
  static Future<void> generateAndShareStatement({
    required List<TransactionEntity> transactions,
    required double totalBalance,
    required double totalIncome,
    required double totalExpense,
  }) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        build: (context) => [
          // Header
          pw.Header(
            level: 0,
            child: pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Text(
                  'FinTrack Monthly Statement',
                  style: const pw.TextStyle(fontSize: 22, fontWeight: pw.FontWeight.bold),
                ),
                pw.Text(
                  DateFormat('MMMM yyyy').format(DateTime.now()),
                  style: const pw.TextStyle(fontSize: 14, color: PdfColors.grey700),
                ),
              ],
            ),
          ),
          pw.SizedBox(height: 16),

          // Summary Box
          pw.Container(
            padding: const pw.EdgeInsets.all(14),
            decoration: const pw.BoxDecoration(
              color: PdfColors.grey100,
              borderRadius: pw.BorderRadius.all(pw.Radius.circular(8)),
            ),
            child: pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceAround,
              children: [
                _buildSummaryColumn('Total Balance', '${totalBalance.toStringAsFixed(2)} EGP'),
                _buildSummaryColumn('Total Income', '+${totalIncome.toStringAsFixed(2)} EGP'),
                _buildSummaryColumn('Total Expense', '-${totalExpense.toStringAsFixed(2)} EGP'),
              ],
            ),
          ),
          pw.SizedBox(height: 24),

          // Transactions Table
          pw.Text(
            'Transaction History',
            style: const pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 10),

          pw.TableHelper.fromTextArray(
            headers: ['Date', 'Title', 'Category', 'Type', 'Amount (EGP)'],
            headerStyle: const pw.TextStyle(fontWeight: pw.FontWeight.bold, color: PdfColors.white),
            headerDecoration: const pw.BoxDecoration(color: PdfColors.teal700),
            cellPadding: const pw.EdgeInsets.all(8),
            data: transactions.map((tx) {
              return [
                DateFormat('yyyy-MM-dd').format(tx.date),
                tx.title,
                tx.category,
                tx.type.toUpperCase(),
                '${tx.type == 'income' ? '+' : '-'}${tx.amount.toStringAsFixed(2)}',
              ];
            }).toList(),
          ),
        ],
      ),
    );

    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => pdf.save(),
      name: 'FinTrack_Statement_${DateFormat('yyyy_MM').format(DateTime.now())}.pdf',
    );
  }

  static pw.Widget _buildSummaryColumn(String label, String value) {
    return pw.Column(
      children: [
        pw.Text(label, style: const pw.TextStyle(fontSize: 11, color: PdfColors.grey700)),
        pw.SizedBox(height: 4),
        pw.Text(value, style: const pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold)),
      ],
    );
  }
}