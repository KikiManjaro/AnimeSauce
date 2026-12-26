import 'package:anime_sauce/menudrawer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slider_drawer/flutter_slider_drawer.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('MenuDrawer renders the three navigation entries',
      (WidgetTester tester) async {
    final key = GlobalKey<SliderMenuContainerState>();
    await tester.pumpWidget(
      MaterialApp(
        home: MenuDrawer(key, key: key),
      ),
    );

    expect(find.text('Search'), findsOneWidget);
    expect(find.text('History'), findsOneWidget);
    expect(find.text('Credits'), findsOneWidget);
  });
}
