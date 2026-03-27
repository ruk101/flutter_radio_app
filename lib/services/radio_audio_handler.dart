import 'package:audio_service/audio_service.dart';
import 'package:audio_session/audio_session.dart';
import 'package:just_audio/just_audio.dart';

class RadioAudioHandler extends BaseAudioHandler with QueueHandler, SeekHandler {
  final AudioPlayer _player = AudioPlayer();
  final String streamUrl;

  RadioAudioHandler({required this.streamUrl}) {
    _init();
  }

  Future<void> _init() async {
    final session = await AudioSession.instance;
    await session.configure(const AudioSessionConfiguration.music());

    // Keep notification + system controls updated
    _player.playerStateStream.listen((state) {
      final playing = state.playing;

      playbackState.add(
        playbackState.value.copyWith(
          controls: [
            playing ? MediaControl.pause : MediaControl.play,
            MediaControl.stop,
          ],
          systemActions: const {MediaAction.play, MediaAction.pause, MediaAction.stop},
          androidCompactActionIndices: const [0, 1],
          playing: playing,
          processingState: _convertState(state.processingState),
        ),
      );
    });
  }

  AudioProcessingState _convertState(ProcessingState state) {
    switch (state) {
      case ProcessingState.idle:
        return AudioProcessingState.idle;
      case ProcessingState.loading:
        return AudioProcessingState.loading;
      case ProcessingState.buffering:
        return AudioProcessingState.buffering;
      case ProcessingState.ready:
        return AudioProcessingState.ready;
      case ProcessingState.completed:
        return AudioProcessingState.completed;
    }
  }

  @override
  Future<void> play() async {
    // Set URL once
    if (_player.audioSource == null) {
      await _player.setUrl(streamUrl);

      // Notification title/subtitle
      mediaItem.add(
        const MediaItem(
          id: 'supreme_radio_live',
          title: 'Supreme Radio',
          artist: 'Live Stream',
        ),
      );
    }
    await _player.play();
  }

  @override
  Future<void> pause() => _player.pause();

  @override
  Future<void> stop() async {
    await _player.stop();
    return super.stop();
  }

  Future<void> setVolume(double v) => _player.setVolume(v);

  Stream<PlayerState> get playerStateStream => _player.playerStateStream;
}
