import 'package:freezed_annotation/freezed_annotation.dart';

part 'album.freezed.dart';

part 'album.g.dart';

@freezed
//@JsonSerializable(fieldRename: FieldRename.snake)
abstract class Album with _$Album {
  const factory Album({
    required String id,
    required String name,
    @JsonKey(name: 'album_art_work') required String albumArtWork,
    required String artist,
  }) = _Album;

  factory Album.fromJson(Map<String, dynamic> json) => _$AlbumFromJson(json);
}
