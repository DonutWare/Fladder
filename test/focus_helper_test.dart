import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:fladder/util/focus_helper.dart';

/// Attaches [node] to its own element and never detaches it, so after the widget is removed the
/// node keeps primary focus with a context that is no longer mounted.
class _LeakyFocus extends StatefulWidget {
  const _LeakyFocus({required this.node});
  final FocusNode node;

  @override
  State<_LeakyFocus> createState() => _LeakyFocusState();
}

class _LeakyFocusState extends State<_LeakyFocus> {
  FocusAttachment? attachment;

  @override
  Widget build(BuildContext context) {
    attachment ??= widget.node.attach(context);
    attachment!.reparent();
    return const SizedBox();
  }
}

void main() {
  testWidgets('isEditableTextFocused ignores a focused node whose context is unmounted', (tester) async {
    final node = FocusNode();
    addTearDown(node.dispose);

    await tester.pumpWidget(Directionality(textDirection: TextDirection.ltr, child: _LeakyFocus(node: node)));
    node.requestFocus();
    await tester.pump();
    expect(FocusManager.instance.primaryFocus, node);

    await tester.pumpWidget(const Directionality(textDirection: TextDirection.ltr, child: SizedBox()));
    expect(node.context?.mounted, isFalse);

    expect(isEditableTextFocused(), isFalse);
  });
}
