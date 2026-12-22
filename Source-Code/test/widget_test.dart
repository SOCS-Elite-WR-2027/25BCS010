import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:geoglobekids/main.dart';

void main() {
  testWidgets('GeoGlobeKids app renders Explore home with globe and progress', (WidgetTester tester) async {
    await tester.pumpWidget(const GeoGlobeKidsApp());
    await tester.pump();

    expect(find.text('GeoGlobeKids'), findsWidgets);
    expect(find.textContaining('Hello, Explorer!'), findsOneWidget);
    expect(find.text('Spin the Globe'), findsOneWidget);
    expect(find.text('Countries to Discover'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
  });
}
