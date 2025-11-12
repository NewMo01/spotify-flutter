import 'package:flutter/material.dart';
import 'package:spotify/data/models/song.dart';
import 'package:spotify/general/general.dart';
import 'package:spotify/presentation/widgets/small_widgets.dart';
import 'package:spotify/presentation/widgets/text.dart';

class NewsPage extends StatelessWidget {
  const NewsPage({super.key, required this.itemCount, required this.songs});

  final int itemCount;
  final List<Song> songs;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      scrollDirection: Axis.horizontal,
      itemBuilder: (listContext, index) {
        return SizedBox(
          width: screenWidth * 0.29,
          child: _buildItemUI(context: context, song: songs[index]),
        );
      },
      separatorBuilder: (_, _) => const SizedBox(width: 14),
      itemCount: itemCount,
    );
  }

  _buildItemUI({required BuildContext context, required Song song}) {
    return GestureDetector(
      onTap: () =>
          Navigator.pushNamed(context, AppRoutes.songPlayer, arguments: {'song': song, 'hero': true }),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Hero(
              tag: song.artist,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  image: DecorationImage(
                    fit: BoxFit.cover,
                    image: NetworkImage(song.imgPath),
                  ),
                ),
                child: Align(
                  alignment: Alignment.bottomRight,
                  child: buildPlayIcon(context: context),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          MyText(txt: song.title, size: 16, weight: FontWeight.bold),
          MyText(txt: song.artist, size: 14, weight: FontWeight.w400),
        ],
      ),
    );
  }
}
