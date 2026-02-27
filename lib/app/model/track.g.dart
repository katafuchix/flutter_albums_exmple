// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'track.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Track _$TrackFromJson(Map<String, dynamic> json) => _Track(
  id: json['id'] as String,
  name: json['name'] as String,
  artist: json['artist'] as String,
  trackAlbum: json['track_album'] as String,
  trackArtWork: json['track_art_work'] as String,
);

Map<String, dynamic> _$TrackToJson(_Track instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'artist': instance.artist,
  'track_album': instance.trackAlbum,
  'track_art_work': instance.trackArtWork,
};
