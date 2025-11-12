import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spotify/data/models/current_user.dart';
import 'package:spotify/data/models/song.dart';
import 'package:spotify/general/general.dart';
import 'package:spotify/logic/cubit/favorite_songs_cubit.dart';
import 'package:spotify/presentation/widgets/appbar.dart';
import 'package:spotify/presentation/widgets/favorite_btn.dart';
import 'package:spotify/presentation/widgets/text.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.user});

  final CurrentUser user;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: isDark ? const Color(0xff1C1B1B) : Color(0xffF8F8F8),
      appBar: MyAppBar(
        refresh: true,
        title: const MyText(txt: 'Profile', size: 17, weight: FontWeight.bold),
        bgColor: isDark ? const Color(0xff2C2B2B) : Colors.white,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildUserInfoCard(isDark),

              Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 28,
                ),
                child: const MyText(
                  txt: 'FAVORITES SONGS',
                  size: 16,
                  weight: FontWeight.bold,
                  color: AppColors.textGrey,
                ),
              ),
              _buildFavList(),
            ],
          ),
        ),
      ),
    );
  }

  _buildFavList() {
    return BlocBuilder<FavoriteSongsCubit, FavoriteSongsState>(
      builder: (context, state) {
        switch (state) {
          case FavoriteSongsLoadingState():
            return const Center(child: CircularProgressIndicator());
          case FavoriteSongsFailedState():
            return Center(child: MyText(txt: state.msg));
          case FavoriteSongsLoadedState():
            return ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              shrinkWrap: true,
              itemBuilder: (context, index) {
                final song = state.songs[index];
                return InkWell(
                  onTap: () => Navigator.of(context).pushNamed(
                    AppRoutes.songPlayer,
                    arguments: {'song': song, 'hero': true},
                  ),
                  child: _buildFavSongItem(song),
                );
              },
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemCount: state.songs.length,
            );
        }
      },
    );
  }

  _buildFavSongItem(Song song) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Row(
          children: [
            Hero(
              tag: song.artist,
              child: Container(
                width: screenWidth * 0.146,
                height: screenWidth * 0.146,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  image: DecorationImage(image: NetworkImage(song.imgPath)),
                ),
              ),
            ),
            SizedBox(width: screenWidth * 0.073),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MyText(txt: song.title, weight: FontWeight.bold, size: 16),
                const SizedBox(height: 6),
                MyText(txt: song.artist, weight: FontWeight.w400, size: 12),
              ],
            ),
          ],
        ),
        Row(
          children: [
            MyText(txt: song.duration.toString().replaceAll(',', ':')),
            SizedBox(width: screenWidth * 0.09),
            FavoriteBtn(songId: song.songId!, isFav: true),
          ],
        ),
      ],
    );
  }

  _buildUserInfoCard(bool isDark) {
    return Container(
      width: double.infinity,
      height: screenHeight * 0.22,

      decoration: BoxDecoration(
        boxShadow: isDark
            ? null
            : [
                const BoxShadow(
                  color: Colors.grey,
                  blurRadius: 8,
                  spreadRadius: 3,
                ),
              ],
        color: isDark ? const Color(0xff2C2B2B) : Colors.white,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(45),
          bottomRight: Radius.circular(45),
        ),
      ),
      child: _buildCardContent(isDark),
    );
  }

  _buildCardContent(bool isDark) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(height: 20),
        CircleAvatar(
          backgroundImage: NetworkImage(user.imgpath),
          radius: screenHeight * 0.05,
        ),
        const SizedBox(height: 12),
        MyText(
          txt: user.email,
          weight: FontWeight.w400,
          size: 12,
          color: isDark ? Color(0xffD8D4D4) : AppColors.textGrey,
        ),
        const SizedBox(height: 8),
        MyText(txt: user.name, size: 20, weight: FontWeight.bold),
        const SizedBox(height: 20),
      ],
    );
  }
}
