import 'package:bloc/bloc.dart';
import 'package:just_audio/just_audio.dart';
import 'package:meta/meta.dart';

part 'song_player_state.dart';

class SongPlayerCubit extends Cubit<SongPlayerState> {
  SongPlayerCubit({required audioPlayer})
    : _audioPlayer = audioPlayer,
      super(SongPlayerLoadingState()) {
    _audioPlayer.playingStream.listen((isPlaying) {
      this.isPlaying = isPlaying;
    });

    _audioPlayer.positionStream.listen((pos) {
      if (pos.inSeconds != 0) {
        currentPos = pos;
        emit(SongPlayerLoadedState());
      }
    });

    _audioPlayer.durationStream.listen((dur) {
      duration = dur ?? Duration(seconds: 0);
    });
  }

  final AudioPlayer _audioPlayer;
  bool isPlaying = false;
  Duration currentPos = Duration(seconds: 0);
  Duration duration = Duration(seconds: 0);

  Future<void> loadAudio(String url) async {
    try {
      await _audioPlayer.setUrl(url);
      emit(SongPlayerLoadedState());
    } catch (e) {}
  }

  Future pauseOrResume() async {
    if (_audioPlayer.playing) {
      await _audioPlayer.stop();
    } else {
      await _audioPlayer.play();
    }
  }

  @override
  Future<void> close() {
    _audioPlayer.dispose();
    return super.close();
  }
}
