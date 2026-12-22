import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

// The page scrolls behind the glass header and the floating bottom bar.
// ensureVisible would stop with the widget right at the edge, under the
// glass, where a finger cannot tap it. This scrolls it to the middle of
// the screen instead, like a real user would.
Future<void> showInMiddle(WidgetTester tester, Finder finder) async {
  await Scrollable.ensureVisible(tester.element(finder.first), alignment: 0.5);
  await tester.pumpAndSettle();
}
