import 'package:flutter_test/flutter_test.dart';
import 'package:anime_sauce/main.dart';
import 'package:anime_sauce/anime.dart';

void main() {
  group('MyApp', () {
    testWidgets('renders without crashing', (WidgetTester tester) async {
      await tester.pumpWidget(MyApp());
      // App boots to /intro which shows IntroViewsFlutter
      expect(find.byType(MyApp), findsOneWidget);
    });
  });

  group('Anime model', () {
    test('toMap round-trips fields', () {
      const img = 'base64image==';
      const name = 'Cowboy Bebop';
      final anime = Anime(img, name);
      final map = anime.toMap();
      expect(map['img'], img);
      expect(map['name'], name);
    });

    test('stores image and name', () {
      final anime = Anime('img1', 'Naruto');
      expect(anime.img, 'img1');
      expect(anime.name, 'Naruto');
      expect(anime.id, isNull);
    });
  });
}
