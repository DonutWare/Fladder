import 'package:material_ui/material_ui.dart';

bool isEditableTextFocused() {
  final focus = FocusManager.instance.primaryFocus;
  if (focus == null) return false;
  final ctx = focus.context;
  // During focus change notifications the focused element can already be unmounted (e.g. a closing dialog);
  // reading its widget would then throw.
  if (ctx == null || !ctx.mounted) return false;

  if (ctx.widget is EditableText) return true;
  return ctx.findAncestorWidgetOfExactType<EditableText>() != null;
}
