import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nlpa2/l10n/app_localizations.dart';
import 'package:nlpa2/models/euicc_profile.dart';
import 'package:nlpa2/utils/bidi.dart';
import 'package:nlpa2/widgets/profile_card.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  Future<BuildContext> contextIn(
    WidgetTester tester,
    TextDirection direction,
  ) async {
    await tester.pumpWidget(
      Directionality(textDirection: direction, child: const SizedBox()),
    );
    return tester.element(find.byType(SizedBox));
  }

  testWidgets('isolates only in right-to-left text', (tester) async {
    var context = await contextIn(tester, TextDirection.ltr);
    expect(isolateLtr(context, '+1 202'), '+1 202');
    expect(ambientStartAlign(context), TextAlign.left);

    context = await contextIn(tester, TextDirection.rtl);
    expect(isolateLtr(context, '+1 202'), '\u2066+1 202\u2069');
    expect(isolateLtr(context, ''), '');
    expect(ambientStartAlign(context), TextAlign.right);
  });

  for (final direction in TextDirection.values) {
    testWidgets('profile card follows ${direction.name}', (tester) async {
      SharedPreferences.setMockInitialValues({});
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Directionality(
            textDirection: direction,
            child: Scaffold(
              body: ProfileCard(
                profile: EuiccProfile(
                  iccid: '8949000000000000012',
                  name: 'Travel',
                  enabled: true,
                ),
                onToggle: (_) {},
                onMenu: () {},
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      final name = tester.getCenter(find.textContaining('Travel').first).dx;
      final knob = tester.getCenter(find.byType(AnimatedAlign)).dx;
      expect(
        direction == TextDirection.ltr ? name < knob : knob < name,
        isTrue,
      );
    });
  }
}
