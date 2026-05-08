import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meyprofile/main.dart';

void main() {
  testWidgets('profile card displays personal information', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ProfileApp());

    expect(find.text('Ahmad Luqman Bin Mohamad Amri'), findsOneWidget);
    expect(find.text('Software Engineering Student'), findsOneWidget);
    expect(find.text('Terengganu, Malaysia'), findsOneWidget);
    expect(find.text('DATE OF BIRTH'), findsOneWidget);
    expect(find.text('11 Ogos 2001'), findsOneWidget);
    expect(find.text('EMAIL'), findsOneWidget);
    expect(find.text('rdluqman@gmail.com'), findsOneWidget);
    expect(find.text('PHONE NUMBER'), findsOneWidget);
    expect(find.text('+60148290848'), findsOneWidget);
    expect(find.text('INSTAGRAM'), findsOneWidget);
    expect(find.text('@ifimeyy'), findsOneWidget);
    expect(find.text('About Me'), findsNothing);
    expect(find.text('Followers'), findsNothing);
    expect(find.text('Following'), findsNothing);
    expect(find.text('Collection'), findsNothing);
    expect(
      find.text(
        '"You can be the prettiest shade of blue but it will never be enough for someone who\'s favorite color is green."',
      ),
      findsOneWidget,
    );
    expect(find.text('Photography Artwork'), findsOneWidget);
    expect(find.text('Portrait Walkway'), findsNothing);
  });
}
