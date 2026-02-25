// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'track.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TrackImpl _$$TrackImplFromJson(Map<String, dynamic> json) => _$TrackImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  artist: json['artist'] as String,
  trackAlbum: json['track_album'] as String,
  trackArtWork: json['track_art_work'] as String,
);

Map<String, dynamic> _$$TrackImplToJson(_$TrackImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'artist': instance.artist,
      'track_album': instance.trackAlbum,
      'track_art_work': instance.trackArtWork,
    };
