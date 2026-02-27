import 'package:freezed_annotation/freezed_annotation.dart';

import 'track.dart';
import 'album.dart';

part 'search_result.freezed.dart';

part 'search_result.g.dart';

@freezed
abstract class SearchResult with _$SearchResult {
  const factory SearchResult({
    // JSONの "Tracks" キーを、Dartの tracks プロパティに紐付ける
    @JsonKey(name: 'Tracks') required List<Track> tracks,

    // JSONの "Albums" キーを、Dartの albums プロパティに紐付ける
    @JsonKey(name: 'Albums') required List<Album> albums,
  }) = _SearchResult;

  factory SearchResult.fromJson(Map<String, dynamic> json) =>
      _$SearchResultFromJson(json);
}
