import 'package:flutter_test/flutter_test.dart';
import 'package:anime_sauce/anime.dart';

void main() {
  test('Anime toMap contains img and name', () {
    final a = Anime('abc123==', 'One Piece');
    expect(a.toMap(), {'img': 'abc123==', 'name': 'One Piece'});
  });

  test('Anime id defaults to null', () {
    final a = Anime('x', 'y');
    expect(a.id, isNull);
  });
}
