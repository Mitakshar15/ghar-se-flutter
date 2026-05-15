import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:gharse_mobile/app.dart';
import 'package:gharse_mobile/widgets/branding/gs_logo.dart';

void main() {
  testWidgets(
    'App boots to the splash screen with the Ghar Se wordmark',
    (tester) async {
      await tester.pumpWidget(const ProviderScope(child: GharSeApp()));
      await tester.pump();

      // GsWordmark uses a RichText with split TextSpans for "Ghar Se" + "."
      // so we assert on the widget itself, not the rendered glyph string.
      expect(find.byType(GsWordmark), findsOneWidget);
      expect(find.text('घर से'), findsOneWidget);
    },
  );
}
