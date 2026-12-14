import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:fladder/widgets/media_query_scaler.dart';

void main() {
  testWidgets('MediaQueryScaler leaves the child unscaled when disabled', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MediaQuery(
        data: MediaQueryData(size: Size(400, 300)),
        child: MediaQueryScaler(enable: false, child: SizedBox(key: ValueKey('child'))),
      ),
    );

    expect(find.byKey(const ValueKey('child')), findsOneWidget);
    expect(find.byType(FittedBox), findsNothing);
  });

  testWidgets('MediaQueryScaler scales the media query when enabled', (WidgetTester tester) async {
    Size? scaledSize;

    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(size: Size(400, 300)),
        child: MediaQueryScaler(
          enable: true,
          scale: 1.5,
          child: Builder(
            builder: (context) {
              scaledSize = MediaQuery.sizeOf(context);
              return const SizedBox();
            },
          ),
        ),
      ),
    );

    expect(find.byType(FittedBox), findsOneWidget);
    expect(scaledSize, const Size(600, 450));
  });
}
