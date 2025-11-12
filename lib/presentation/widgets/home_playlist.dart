import 'package:flutter/material.dart';
import 'package:spotify/data/models/song.dart';
import 'package:spotify/general/general.dart';
import 'package:spotify/presentation/widgets/favorite_btn.dart';
import 'package:spotify/presentation/widgets/small_widgets.dart';
import 'package:spotify/presentation/widgets/text.dart';

class MyPlaylist extends StatelessWidget {
  MyPlaylist({super.key, required this.scrollController, required this.songs});

  final ScrollController scrollController;
  final List<Song> songs;
  String title = '';
  String artist = '';
  String duration = '';

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      controller: scrollController,
      shrinkWrap: true,
      itemBuilder: (context, index) {
        title = songs[index].title;
        artist = songs[index].artist;
        duration = songs[index].duration.toString().replaceAll('.', ':');
        return _buildPlaylistItem(context, songs[index]);
      },
      separatorBuilder: (_, _) => const SizedBox(height: 20),
      itemCount: songs.length,
    );
  }

  _buildPlaylistItem(BuildContext context, Song song) {
    return InkWell(
      onTap: () => Navigator.pushNamed(
        context,
        AppRoutes.songPlayer,
        arguments: {'song': song, 'hero': false},
      ),
      child: Padding(
        padding: EdgeInsets.only(right: screenWidth * 0.068),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              children: [
                buildPlayIcon(context: context, radius: 22, iconSize: 35),
                const SizedBox(width: 22),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MyText(txt: title, size: 16, weight: FontWeight.bold),
                    MyText(txt: artist, size: 12, weight: FontWeight.w400),
                  ],
                ),
              ],
            ),
            Row(
              children: [
                MyText(txt: duration, size: 15, weight: FontWeight.w400),
                SizedBox(width: screenWidth * 0.122),
                FavoriteBtn(
                        isFav: song.isFavorite!,
                        songId: song.songId!,
                      )
                   
               
              ],
            ),
          ],
        ),
      ),
    );
  }

}
