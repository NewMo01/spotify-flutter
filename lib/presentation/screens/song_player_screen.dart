import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spotify/data/models/song.dart';
import 'package:spotify/general/general.dart';
import 'package:spotify/logic/cubit/song_player_cubit.dart';
import 'package:spotify/presentation/widgets/appbar.dart';
import 'package:spotify/presentation/widgets/favorite_btn.dart';

import 'package:spotify/presentation/widgets/text.dart';

class SongPlayerScreen extends StatelessWidget {
  const SongPlayerScreen({
    super.key,
    required this.song,
    required this.useHero,
  });

  final Song song;
  final bool useHero;

  @override
  Widget build(BuildContext context) {
    BlocProvider.of<SongPlayerCubit>(context).loadAudio(song.audioPath);
    return SafeArea(
      child: Scaffold(
        appBar: const MyAppBar(
          title: MyText(txt: 'Song Player', size: 18, weight: FontWeight.bold),
          actions: [
            IconButton(onPressed: null, icon: Icon(Icons.more_vert_rounded)),
          ],
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: screenWidth * 0.068,
              vertical: 8.0,
            ),
            child: Column(
              children: [
                _buildImgCover(),
                const SizedBox(height: 18),
                _buildRowDetails(),
                SizedBox(height: screenHeight * 0.055),
                _buildSlider(),
                SizedBox(height: screenHeight * 0.081),
                _buildAudioControlBtns(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  _buildAudioControlBtns() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: screenHeight * 0.079,
          height: screenHeight * 0.079,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.green,
          ),
          child: BlocBuilder<SongPlayerCubit, SongPlayerState>(
            builder: (blocContext, state) {
              switch (state) {
                case SongPlayerLoadingState():
                  return const Center(child: CircularProgressIndicator());
                case SongPlayerLoadedState():
                  return IconButton(
                    onPressed: () async {
                      await blocContext.read<SongPlayerCubit>().pauseOrResume();
                    },
                    icon: Icon(
                      blocContext.read<SongPlayerCubit>().isPlaying
                          ? Icons.pause
                          : Icons.play_arrow,
                      size: 32,
                      color: Colors.white,
                    ),
                    enableFeedback: false,
                  );
              }
            },
          ),
        ),
      ],
    );
  }

  _buildSlider() {
    return BlocBuilder<SongPlayerCubit, SongPlayerState>(
      builder: (context, state) {
        switch (state) {
          case SongPlayerLoadingState():
            return LinearProgressIndicator();
          case SongPlayerLoadedState():
            return Builder(
              builder: (context) => Column(
                children: [
                  Slider(
                    value: context
                        .read<SongPlayerCubit>()
                        .currentPos
                        .inSeconds
                        .toDouble(),
                    min: 0.0,
                    max: context
                        .read<SongPlayerCubit>()
                        .duration
                        .inSeconds
                        .toDouble(),
                    activeColor: Theme.of(context).brightness == Brightness.dark
                        ? Color(0xffB7B7B7)
                        : Color(0xff434343),

                    onChanged: (v) {},
                    padding: EdgeInsets.zero,
                  ),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      MyText(
                        txt: _textDurationFormat(
                          context.read<SongPlayerCubit>().currentPos,
                        ),
                        size: 12,
                        weight: FontWeight.bold,
                        color: Theme.of(context).brightness == Brightness.dark
                            ? const Color(0xff878787)
                            : const Color(0xff404040),
                      ),
                      MyText(
                        txt: _textDurationFormat(
                          context.read<SongPlayerCubit>().duration,
                        ),
                        size: 12,
                        weight: FontWeight.bold,
                        color: Theme.of(context).brightness == Brightness.dark
                            ? const Color(0xff878787)
                            : const Color(0xff404040),
                      ),
                    ],
                  ),
                ],
              ),
            );
        }
      },
    );
  }

  _textDurationFormat(Duration duration) =>
      "${duration.inMinutes.remainder(60).toString().padLeft(2, '0')}:${duration.inSeconds.remainder(60).toString().padLeft(2, '0')}";

  _buildRowDetails() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MyText(txt: song.title, weight: FontWeight.bold, size: 20),
            const SizedBox(height: 4),
            MyText(txt: song.artist, size: 20, weight: FontWeight.w400),
          ],
        ),

        FavoriteBtn(
          size: 35,
          disable: true,
          color: const Color(0xff6C6C6C),
          songId: song.songId!,
          isFav: song.isFavorite!,
        ),
      ],
    );
  }

  _buildImgCover() {
    return useHero
        ? Hero(
            tag: song.artist,
            child: Container(
              width: double.infinity,
              height: screenHeight * 0.41,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                image: DecorationImage(
                  image: NetworkImage(song.imgPath),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          )
        : Container(
            width: double.infinity,
            height: screenHeight * 0.41,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              image: DecorationImage(
                image: NetworkImage(song.imgPath),
                fit: BoxFit.cover,
              ),
            ),
          );
  }
}
