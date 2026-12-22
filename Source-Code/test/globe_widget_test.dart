import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geoglobekids/data/countries_data.dart';
import 'package:geoglobekids/widgets/interactive_globe.dart';

void main() {
  testWidgets('interactive globe renders and shows controls', (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: InteractiveGlobe(countries: kCountries.take(5).toList(), selectedId: null, onCountrySelected: (_) {}),
      ),
    ));
    expect(find.byIcon(Icons.zoom_in), findsOneWidget);
    expect(find.byIcon(Icons.zoom_out), findsOneWidget);
    expect(find.textContaining('Drag to spin'), findsOneWidget);
  });
}
