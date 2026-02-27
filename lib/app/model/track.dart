import 'package:freezed_annotation/freezed_annotation.dart';

part 'track.freezed.dart';

part 'track.g.dart';

@freezed
//@JsonSerializable(fieldRename: FieldRename.snake)
abstract class Track with _$Track {
  const factory Track({
    required String id,
    required String name,
    required String artist,
    @JsonKey(name: 'track_album') required String trackAlbum,
    @JsonKey(name: 'track_art_work') required String trackArtWork,
  }) = _Track;

  factory Track.fromJson(Map<String, dynamic> json) => _$TrackFromJson(json);
}
