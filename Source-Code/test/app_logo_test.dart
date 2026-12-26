import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geoglobekids/widgets/app_logo.dart';

void main() {
  testWidgets('app logo renders the bundled globe image', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: Scaffold(body: AppLogo(size: 40))));
    final image = tester.widget<Image>(find.byType(Image));
    expect(image.image, isA<AssetImage>());
    expect((image.image as AssetImage).assetName, 'assets/logo.jpg');
    expect(tester.takeException(), isNull);
  });
}
