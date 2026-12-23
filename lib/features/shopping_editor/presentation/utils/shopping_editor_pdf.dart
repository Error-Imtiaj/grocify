import 'dart:typed_data';

import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import 'package:grocify/core/settings/bloc/app_setting_state.dart';
import 'package:grocify/features/shopping_editor/presentation/utils/shopping_editor_currency.dart';
import 'package:grocify/features/shopping_lists/domain/entities/shopping_item.dart';
import 'package:grocify/features/shopping_lists/domain/entities/shopping_list.dart';

class ShoppingEditorPdf {
  const ShoppingEditorPdf._();

  // ------------------------------------------------------------
  // GRO CIFY BRAND COLORS
  // ------------------------------------------------------------

  static const PdfColor lime = PdfColor.fromInt(0xFFC8F45D);
  static const PdfColor fresh = PdfColor.fromInt(0xFFD8F78B);
  static const PdfColor cream = PdfColor.fromInt(0xFFF8F7EE);
  static const PdfColor paper = PdfColor.fromInt(0xFFFFFEF9);
  static const PdfColor soft = PdfColor.fromInt(0xFFF0F1E2);
  static const PdfColor ink = PdfColor.fromInt(0xFF212419);
  static const PdfColor mutedInk = PdfColor.fromInt(0xFF53594A);
  static const PdfColor outline = PdfColor.fromInt(0xFF282B20);
  static const PdfColor divider = PdfColor.fromInt(0xFFDBDDCD);
  static const PdfColor progressColor = PdfColor.fromInt(0xFFA1D43E);

  // ------------------------------------------------------------
  // ASSETS
  // ------------------------------------------------------------

  static const String _logoPath = 'assets/logo/app-logo.png';

  static const String _spaceGroteskBoldPath =
      'assets/fonts/SpaceGrotesk-Bold.ttf';

  static const String _dmSansRegularPath = 'assets/fonts/DMSans-Regular.ttf';

  static const String _dmSansSemiBoldPath = 'assets/fonts/DMSans-SemiBold.ttf';

  static const String _dmSansBoldPath = 'assets/fonts/DMSans-Bold.ttf';

  static Future<pw.Font> _loadFont(String path, pw.Font fallback) async {
    try {
      final data = await rootBundle.load(path);
      return pw.Font.ttf(data);
    } catch (_) {
      return fallback;
    }
  }

  static Future<Uint8List?> _loadLogo() async {
    try {
      final data = await rootBundle.load(_logoPath);
      return data.buffer.asUint8List();
    } catch (_) {
      return null;
    }
  }

  // ------------------------------------------------------------
  // PDF DOWNLOAD
  // ------------------------------------------------------------

  static Future<void> download({
    required ShoppingList list,
    required List<ShoppingItem> items,
    required AppSettingsState settings,
  }) async {
    final document = pw.Document();

    final remaining = items.where((item) => !item.isPurchased).toList();
    final purchased = items.where((item) => item.isPurchased).toList();

    final total = items.fold<int>(
      0,
      (sum, item) => sum + (item.estimatedPriceMinor * item.quantity).round(),
    );

    final remainingTotal = remaining.fold<int>(
      0,
      (sum, item) => sum + (item.estimatedPriceMinor * item.quantity).round(),
    );

    final purchasedTotal = purchased.fold<int>(
      0,
      (sum, item) => sum + (item.estimatedPriceMinor * item.quantity).round(),
    );

    final itemCount = items.length;
    final purchasedCount = purchased.length;

    final progress = itemCount == 0 ? 0.0 : purchasedCount / itemCount;

    final logoBytes = await _loadLogo();

    final logoImage = logoBytes != null ? pw.MemoryImage(logoBytes) : null;

    // Load the same font families used by the Flutter app.
    final headingFont = await _loadFont(
      _spaceGroteskBoldPath,
      pw.Font.helveticaBold(),
    );

    final bodyFont = await _loadFont(_dmSansRegularPath, pw.Font.helvetica());

    final semiBoldFont = await _loadFont(
      _dmSansSemiBoldPath,
      pw.Font.helveticaBold(),
    );

    final boldFont = await _loadFont(_dmSansBoldPath, pw.Font.helveticaBold());

    final pdfTheme = pw.ThemeData.withFont(base: bodyFont, bold: boldFont);

    String formatPrice(int amountMinor) {
      return ShoppingEditorCurrency.formatPrice(
        amountMinor: amountMinor,
        fromCurrency: list.currencyCode,
        settings: settings,
      );
    }

    String formatQuantity(ShoppingItem item) {
      final quantity = item.quantity == item.quantity.roundToDouble()
          ? item.quantity.toInt().toString()
          : item.quantity.toString();

      final unit = item.unit?.trim() ?? '';

      return unit.isEmpty ? quantity : '$quantity $unit';
    }

    final dateText = DateFormat('MMM d, yyyy').format(list.createdAt);

    // ----------------------------------------------------------
    // TEXT HELPERS
    // ----------------------------------------------------------

    pw.TextStyle headingStyle({double size = 18, PdfColor color = ink}) {
      return pw.TextStyle(font: headingFont, fontSize: size, color: color);
    }

    pw.TextStyle bodyStyle({
      double size = 10,
      PdfColor color = ink,
      bool bold = false,
    }) {
      return pw.TextStyle(
        font: bold ? boldFont : bodyFont,
        fontSize: size,
        color: color,
      );
    }

    // ----------------------------------------------------------
    // SECTION HEADER
    // ----------------------------------------------------------

    pw.Widget sectionHeader({
      required String title,
      required int count,
      required bool isPurchased,
    }) {
      return pw.Container(
        padding: const pw.EdgeInsets.symmetric(horizontal: 13, vertical: 11),
        decoration: pw.BoxDecoration(
          color: isPurchased ? soft : lime,
          border: pw.Border.all(color: outline, width: 1.5),
          borderRadius: pw.BorderRadius.circular(9),
        ),
        child: pw.Row(
          children: [
            pw.Expanded(child: pw.Text(title, style: headingStyle(size: 14))),
            pw.Container(
              padding: const pw.EdgeInsets.symmetric(
                horizontal: 9,
                vertical: 4,
              ),
              decoration: pw.BoxDecoration(
                color: paper,
                border: pw.Border.all(color: outline, width: 1),
                borderRadius: pw.BorderRadius.circular(20),
              ),
              child: pw.Text(
                '$count ${count == 1 ? 'ITEM' : 'ITEMS'}',
                style: pw.TextStyle(font: boldFont, fontSize: 8, color: ink),
              ),
            ),
          ],
        ),
      );
    }

    // ----------------------------------------------------------
    // PRODUCT TABLE
    // ----------------------------------------------------------

    pw.Widget productTable(List<ShoppingItem> productItems) {
      if (productItems.isEmpty) {
        return pw.Container(
          width: double.infinity,
          padding: const pw.EdgeInsets.all(16),
          decoration: pw.BoxDecoration(
            color: paper,
            border: pw.Border.all(color: divider, width: 1),
            borderRadius: pw.BorderRadius.circular(8),
          ),
          child: pw.Text(
            'No items in this section.',
            style: bodyStyle(color: mutedInk, size: 10),
          ),
        );
      }

      return pw.Table(
        border: pw.TableBorder(
          horizontalInside: pw.BorderSide(color: divider, width: 0.7),
          bottom: pw.BorderSide(color: divider, width: 0.7),
        ),
        columnWidths: {
          0: const pw.FlexColumnWidth(4),
          1: const pw.FlexColumnWidth(1.5),
          2: const pw.FlexColumnWidth(2),
        },
        children: [
          // Table header
          pw.TableRow(
            decoration: const pw.BoxDecoration(color: soft),
            children: [
              _tableHeader('PRODUCT'),
              _tableHeader('QTY'),
              _tableHeader('ESTIMATED', align: pw.TextAlign.right),
            ],
          ),

          // Product rows
          ...productItems.map((item) {
            final itemTotal = (item.estimatedPriceMinor * item.quantity)
                .round();

            return pw.TableRow(
              children: [
                pw.Padding(
                  padding: const pw.EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 11,
                  ),
                  child: pw.Row(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Container(
                        width: 13,
                        height: 13,
                        margin: const pw.EdgeInsets.only(right: 8, top: 1),
                        decoration: pw.BoxDecoration(
                          color: item.isPurchased ? lime : paper,
                          border: pw.Border.all(color: outline, width: 1),
                          borderRadius: pw.BorderRadius.circular(3),
                        ),
                        child: item.isPurchased
                            ? pw.Center(
                                child: pw.Text(
                                  'x',
                                  style: pw.TextStyle(
                                    font: boldFont,
                                    fontSize: 9,
                                    color: ink,
                                  ),
                                ),
                              )
                            : null,
                      ),
                      pw.Expanded(
                        child: pw.Text(
                          item.name,
                          style: pw.TextStyle(
                            font: semiBoldFont,
                            fontSize: 10,
                            color: ink,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                pw.Padding(
                  padding: const pw.EdgeInsets.symmetric(
                    horizontal: 7,
                    vertical: 11,
                  ),
                  child: pw.Text(
                    formatQuantity(item),
                    style: bodyStyle(size: 9, color: mutedInk),
                  ),
                ),
                pw.Padding(
                  padding: const pw.EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 11,
                  ),
                  child: pw.Text(
                    formatPrice(itemTotal),
                    textAlign: pw.TextAlign.right,
                    style: pw.TextStyle(
                      font: semiBoldFont,
                      fontSize: 9,
                      color: ink,
                    ),
                  ),
                ),
              ],
            );
          }),
        ],
      );
    }

    // ----------------------------------------------------------
    // TOTAL SUMMARY CARD
    // ----------------------------------------------------------

    pw.Widget totalSummary() {
      return pw.Container(
        width: double.infinity,
        padding: const pw.EdgeInsets.all(17),
        decoration: pw.BoxDecoration(
          color: lime,
          border: pw.Border.all(color: outline, width: 2),
          borderRadius: pw.BorderRadius.circular(12),
        ),
        child: pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text(
              'ESTIMATED TOTAL',
              style: pw.TextStyle(
                font: boldFont,
                fontSize: 9,
                letterSpacing: 1.2,
                color: ink,
              ),
            ),
            pw.SizedBox(height: 5),
            pw.Text(formatPrice(total), style: headingStyle(size: 27)),
            pw.SizedBox(height: 15),

            pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Text(
                  'SHOPPING PROGRESS',
                  style: pw.TextStyle(font: boldFont, fontSize: 8, color: ink),
                ),
                pw.Text(
                  '$purchasedCount / $itemCount ITEMS',
                  style: pw.TextStyle(font: boldFont, fontSize: 8, color: ink),
                ),
              ],
            ),

            pw.SizedBox(height: 7),

            // Progress bar
            pw.Container(
              width: double.infinity,
              height: 9,
              decoration: pw.BoxDecoration(
                color: PdfColor.fromInt(0xFFEDF0DF),
                border: pw.Border.all(color: outline, width: 0.8),
                borderRadius: pw.BorderRadius.circular(10),
              ),
              child: pw.Align(
                alignment: pw.Alignment.centerLeft,
                child: pw.Container(
                  width: 100 * progress,
                  height: 9,
                  decoration: pw.BoxDecoration(
                    color: progressColor,
                    borderRadius: pw.BorderRadius.circular(10),
                  ),
                ),
              ),
            ),

            pw.SizedBox(height: 12),

            pw.Row(
              children: [
                pw.Expanded(
                  child: _summaryStat(
                    label: 'REMAINING',
                    value: remaining.length.toString(),
                  ),
                ),
                pw.SizedBox(width: 8),
                pw.Expanded(
                  child: _summaryStat(
                    label: 'PURCHASED',
                    value: purchased.length.toString(),
                  ),
                ),
                pw.SizedBox(width: 8),
                pw.Expanded(
                  child: _summaryStat(
                    label: 'TOTAL ITEMS',
                    value: itemCount.toString(),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    }

    // ----------------------------------------------------------
    // DOCUMENT
    // ----------------------------------------------------------

    document.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        theme: pdfTheme,
        margin: const pw.EdgeInsets.fromLTRB(32, 30, 32, 35),

        header: (context) {
          return pw.Container(
            margin: const pw.EdgeInsets.only(bottom: 18),
            padding: const pw.EdgeInsets.only(bottom: 10),
            decoration: const pw.BoxDecoration(
              border: pw.Border(
                bottom: pw.BorderSide(color: outline, width: 1.5),
              ),
            ),
            child: pw.Row(
              children: [
                if (logoImage != null)
                  pw.Image(
                    logoImage,
                    width: 39,
                    height: 39,
                    fit: pw.BoxFit.contain,
                  )
                else
                  pw.Container(
                    width: 39,
                    height: 39,
                    decoration: pw.BoxDecoration(
                      color: lime,
                      border: pw.Border.all(color: outline, width: 1.5),
                      borderRadius: pw.BorderRadius.circular(8),
                    ),
                    child: pw.Center(
                      child: pw.Text('G', style: headingStyle(size: 22)),
                    ),
                  ),

                pw.SizedBox(width: 10),

                pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text('GROCIFY', style: headingStyle(size: 17)),
                    pw.Text(
                      'PLAN SMARTER. SHOP BETTER.',
                      style: pw.TextStyle(
                        font: boldFont,
                        fontSize: 7,
                        letterSpacing: 0.7,
                        color: mutedInk,
                      ),
                    ),
                  ],
                ),

                pw.Spacer(),

                pw.Container(
                  padding: const pw.EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 6,
                  ),
                  decoration: pw.BoxDecoration(
                    color: lime,
                    border: pw.Border.all(color: outline, width: 1),
                    borderRadius: pw.BorderRadius.circular(5),
                  ),
                  child: pw.Text(
                    'SHOPPING LIST',
                    style: pw.TextStyle(
                      font: boldFont,
                      fontSize: 7,
                      color: ink,
                    ),
                  ),
                ),
              ],
            ),
          );
        },

        footer: (context) {
          return pw.Container(
            margin: const pw.EdgeInsets.only(top: 15),
            padding: const pw.EdgeInsets.only(top: 9),
            decoration: const pw.BoxDecoration(
              border: pw.Border(top: pw.BorderSide(color: divider, width: 1)),
            ),
            child: pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Text(
                  'GROCIFY  •  YOUR SHOPPING COMPANION',
                  style: pw.TextStyle(
                    font: boldFont,
                    fontSize: 7,
                    color: mutedInk,
                  ),
                ),
                pw.Text(
                  'PAGE ${context.pageNumber} OF ${context.pagesCount}',
                  style: pw.TextStyle(
                    font: boldFont,
                    fontSize: 7,
                    color: mutedInk,
                  ),
                ),
              ],
            ),
          );
        },

        build: (context) => [
          // List title
          pw.Text(list.name, style: headingStyle(size: 27)),

          pw.SizedBox(height: 5),

          pw.Row(
            children: [
              pw.Text(
                'CREATED $dateText',
                style: pw.TextStyle(
                  font: boldFont,
                  fontSize: 8,
                  color: mutedInk,
                  letterSpacing: 0.5,
                ),
              ),
              pw.SizedBox(width: 8),
              pw.Container(
                width: 4,
                height: 4,
                decoration: const pw.BoxDecoration(
                  color: progressColor,
                  shape: pw.BoxShape.circle,
                ),
              ),
              pw.SizedBox(width: 8),
              pw.Text(
                list.currencyCode,
                style: pw.TextStyle(
                  font: boldFont,
                  fontSize: 8,
                  color: mutedInk,
                ),
              ),
            ],
          ),

          pw.SizedBox(height: 20),

          totalSummary(),

          pw.SizedBox(height: 25),

          // Remaining products
          sectionHeader(
            title: 'Remaining items',
            count: remaining.length,
            isPurchased: false,
          ),

          pw.SizedBox(height: 8),

          productTable(remaining),

          pw.SizedBox(height: 22),

          // Purchased products
          sectionHeader(
            title: 'Purchased items',
            count: purchased.length,
            isPurchased: true,
          ),

          pw.SizedBox(height: 8),

          productTable(purchased),

          pw.SizedBox(height: 20),

          // Bottom financial summary
          pw.Container(
            padding: const pw.EdgeInsets.all(13),
            decoration: pw.BoxDecoration(
              color: cream,
              border: pw.Border.all(color: outline, width: 1.5),
              borderRadius: pw.BorderRadius.circular(9),
            ),
            child: pw.Column(
              children: [
                _priceSummaryRow(
                  label: 'Remaining estimated cost',
                  value: formatPrice(remainingTotal),
                ),
                pw.SizedBox(height: 7),
                _priceSummaryRow(
                  label: 'Purchased estimated cost',
                  value: formatPrice(purchasedTotal),
                ),
                pw.Padding(
                  padding: const pw.EdgeInsets.symmetric(vertical: 9),
                  child: pw.Divider(color: outline, thickness: 1),
                ),
                _priceSummaryRow(
                  label: 'TOTAL ESTIMATED COST',
                  value: formatPrice(total),
                  isTotal: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );

    await Printing.layoutPdf(
      onLayout: (_) async => document.save(),
      name: '${list.name}.pdf',
    );
  }

  // ------------------------------------------------------------
  // REUSABLE PDF WIDGETS
  // ------------------------------------------------------------

  static pw.Widget _tableHeader(
    String text, {
    pw.TextAlign align = pw.TextAlign.left,
  }) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(horizontal: 9, vertical: 9),
      child: pw.Text(
        text,
        textAlign: align,
        style: pw.TextStyle(
          font: pw.Font.helveticaBold(),
          fontSize: 7,
          color: mutedInk,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  static pw.Widget _summaryStat({
    required String label,
    required String value,
  }) {
    return pw.Container(
      padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 7),
      decoration: pw.BoxDecoration(
        color: paper,
        border: pw.Border.all(color: outline, width: 0.8),
        borderRadius: pw.BorderRadius.circular(5),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            value,
            style: pw.TextStyle(
              font: pw.Font.helveticaBold(),
              fontSize: 13,
              color: ink,
            ),
          ),
          pw.SizedBox(height: 2),
          pw.Text(
            label,
            style: pw.TextStyle(
              font: pw.Font.helveticaBold(),
              fontSize: 6,
              color: mutedInk,
            ),
          ),
        ],
      ),
    );
  }

  static pw.Widget _priceSummaryRow({
    required String label,
    required String value,
    bool isTotal = false,
  }) {
    return pw.Row(
      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
      children: [
        pw.Expanded(
          child: pw.Text(
            label,
            style: pw.TextStyle(
              font: isTotal ? pw.Font.helveticaBold() : pw.Font.helvetica(),
              fontSize: isTotal ? 10 : 9,
              color: ink,
            ),
          ),
        ),
        pw.Text(
          value,
          style: pw.TextStyle(
            font: pw.Font.helveticaBold(),
            fontSize: isTotal ? 12 : 9,
            color: ink,
          ),
        ),
      ],
    );
  }
}
