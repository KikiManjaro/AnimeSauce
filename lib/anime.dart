import 'package:flutter/cupertino.dart';

class Anime {
  int? id;
  final String img;
  final String name;

  Anime(this.img, this.name, {this.id});

  Map<String, dynamic> toMap() {
    return {'img': img, 'name': name};
  }

  factory Anime.fromMap(Map<String, dynamic> map, {int? rowId}) {
    return Anime(
      map['img'] as String,
      map['name'] as String,
      id: rowId ?? map['rowid'] as int?,
    );
  }
}
