import 'package:spotify/general/general.dart';

class Song {
   String? songId;
  final String title;
  final String artist;
  final String imgPath;
  final String audioPath;
  final double duration;
   bool? isFavorite;

  Song({
    required this.title,
    required this.artist,
    required this.imgPath,
    required this.audioPath,
    required this.duration,
     this.songId,
    this.isFavorite,
  });

  factory Song.fromJson(Map<String, dynamic> json) => Song(
    songId: json['songId'],
    isFavorite: json['isFavorite'],
    title: json['title'] as String,
    artist: json['artist'] as String,
    imgPath: songsImgs[json['artist']]!,
    duration: json['duration'] as double,
    audioPath: '${songsAudios[json['artist']]}',
  );

  toJson() => {
    'title': title,
    'artist': artist,
    'duration': duration,
    'isFavorite': isFavorite,
    'songId': songId,
  };
}
