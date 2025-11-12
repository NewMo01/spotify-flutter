import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spotify/data/repo/songs_repo.dart';
import 'package:spotify/general/injection.dart';
import 'package:spotify/logic/cubit/favorite_button_cubit.dart';

class FavoriteBtn extends StatelessWidget {
  final double? size;
  final Color color;
  final bool isFav;
  final String songId;
  final bool disable;

  const FavoriteBtn({
    super.key,
    this.size,
    this.color = const Color.fromRGBO(180, 180, 180, 1),
    this.isFav = false,
    this.disable = false,
    required this.songId,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => FavoriteBtnCubit(repo: getIt<SongsRepo>()),
      child: BlocBuilder<FavoriteBtnCubit, FavoriteBtnState>(
        builder: (context2, state) {
          switch (state) {
            case FavoriteCheckingState():
              return InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: () =>
                    context2.read<FavoriteBtnCubit>().updateFavorite(songId),
                child: Icon(
                  isFav ? Icons.favorite : Icons.favorite_border_rounded,
                  color: color,
                  size: size,
                ),
              );
            case FavoriteCheckedState():
              return InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: disable
                    ? null
                    : () => context2.read<FavoriteBtnCubit>().updateFavorite(
                        songId,
                      ),
                child: Icon(
                  state.isFav ? Icons.favorite : Icons.favorite_border_rounded,
                  color: color,
                  size: size,
                ),
              );
            default:
              return Center();
          }
        },
      ),
    );
  }
}
