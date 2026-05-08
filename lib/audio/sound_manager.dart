import 'package:audioplayers/audioplayers.dart';

class SoundManager {
  final _startFour = AudioPlayer();
  final _pausa = AudioPlayer();
  final _complete = AudioPlayer();

  void playStartFour() =>
      _startFour.play(AssetSource('sounds/04_start_four.mp3'));

  void playPausa() =>
      _pausa.play(AssetSource('sounds/02_pause.mp3'));

  void playComplete() =>
      _complete.play(AssetSource('sounds/05_complete.mp3'));

  void dispose() {
    _startFour.dispose();
    _pausa.dispose();
    _complete.dispose();
  }
}
