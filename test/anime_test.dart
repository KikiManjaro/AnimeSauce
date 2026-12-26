import 'package:anime_sauce/anime.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Anime toMap contains img and name', () {
    final a = Anime('abc123==', 'One Piece');
    expect(a.toMap(), {'img': 'abc123==', 'name': 'One Piece'});
  });

  test('Anime id defaults to null', () {
    final a = Anime('x', 'y');
    expect(a.id, isNull);
  });

  test('Anime fromMap round-trips img, name and rowid', () {
    final a = Anime.fromMap({'img': 'i', 'name': 'n', 'rowid': 42});
    expect(a.img, 'i');
    expect(a.name, 'n');
    expect(a.id, 42);
  });

  test('Anime.fromMap uses an explicit rowId when provided', () {
    final a = Anime.fromMap({'img': 'i', 'name': 'n', 'rowid': 42}, rowId: 7);
    expect(a.id, 7);
  });
}
