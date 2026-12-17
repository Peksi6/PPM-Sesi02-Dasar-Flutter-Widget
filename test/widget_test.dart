import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ppm_sesi02/main.dart';

void main() {
  testWidgets('Pengujian halaman Product dan Profile', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Dimas Budi Santoso'), findsOneWidget);

    expect(find.text('Headphone Wireless'), findsOneWidget);

    expect(find.text('0 Like'), findsOneWidget);

    // Pengujian tombol Favorite
    final favoriteButton = find.byIcon(Icons.favorite_border);

    await tester.ensureVisible(favoriteButton);
    await tester.tap(favoriteButton);
    await tester.pumpAndSettle();

    expect(find.text('1 Like'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.favorite));
    await tester.pumpAndSettle();

    expect(find.text('0 Like'), findsOneWidget);

    // Pengujian tombol plus
    final plusButton = find.byIcon(Icons.add_circle);

    await tester.ensureVisible(plusButton);
    await tester.tap(plusButton);
    await tester.pumpAndSettle();

    expect(find.text('Rp300.000'), findsOneWidget);

    // Pengujian tombol minus
    final minusButton = find.byIcon(Icons.remove_circle);

    await tester.ensureVisible(minusButton);
    await tester.tap(minusButton);
    await tester.pumpAndSettle();

    expect(find.text('1'), findsOneWidget);

    // Pengujian batas minimal jumlah produk
    final minusWidget = tester.widget<IconButton>(
      find.widgetWithIcon(IconButton, Icons.remove_circle),
    );

    expect(minusWidget.onPressed, isNull);

    // Pengujian tombol keranjang
    final cartButton = find.text('Tambah ke Keranjang');

    await tester.ensureVisible(cartButton);
    await tester.tap(cartButton);
    await tester.pumpAndSettle();

    expect(find.byType(SnackBar), findsOneWidget);
  });
}
