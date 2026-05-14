import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:gharse_mobile/app.dart';

void main() {
  testWidgets('App boots to the splash screen with the Ghar Se wordmark', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: GharSeApp()));
    await tester.pump();

    expect(find.text('Ghar Se.'), findsOneWidget);
    expect(find.text('घर से'), findsOneWidget);
  });
}
