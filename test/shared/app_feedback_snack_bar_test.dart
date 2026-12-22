import 'package:flutter/material.dart';
import 'package:flutter_fractals/core/theme/app_theme.dart';
import 'package:flutter_fractals/shared/widgets/app_feedback_snack_bar.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  for (final (name, theme) in [
    ('dark', AppTheme.dark),
    ('OLED', AppTheme.oled),
    ('high contrast', AppTheme.highContrast),
  ]) {
    testWidgets('$name messages close without triggering the action', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(theme: theme, home: const Scaffold()),
      );
      final context = tester.element(find.byType(Scaffold));
      final messenger = ScaffoldMessenger.of(context);
      final close = find.byTooltip(
        MaterialLocalizations.of(context).closeButtonTooltip,
      );
      var retries = 0;
      final notice = messenger.showSnackBar(
        SnackBar(
          content: const Text('Report saved locally'),
          action: SnackBarAction(label: 'Retry', onPressed: () => retries++),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Retry').hitTestable(), findsOneWidget);
      await tester.tap(close);
      await tester.pumpAndSettle();
      expect(find.byType(SnackBar), findsNothing);
      expect(await notice.closed, SnackBarClosedReason.dismiss);
      expect(retries, 0);

      for (final success in [true, false]) {
        messenger.showSnackBar(
          appFeedbackSnackBar(
            message: success ? 'Saved' : 'Failed',
            success: success,
          ),
        );
        await tester.pumpAndSettle();
        final icon = tester.element(find.byIcon(Icons.close));
        expect(IconTheme.of(icon).color, AppColors.background);
        await tester.tap(close);
        await tester.pumpAndSettle();
        expect(find.byType(SnackBar), findsNothing);
      }
    });
  }
}
