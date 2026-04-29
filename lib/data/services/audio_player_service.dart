import 'package:just_audio/just_audio.dart';

/// Service for playing Murottal audio
class AudioPlayerService {
  final AudioPlayer _player = AudioPlayer();

  AudioPlayer get player => _player;

  Stream<PlayerState> get playerStateStream => _player.playerStateStream;
  Stream<Duration?> get positionStream => _player.positionStream;
  Stream<Duration?> get durationStream => _player.durationStream;

  bool get isPlaying => _player.playing;
  int? get currentIndex => _player.currentIndex;

  /// Play a single audio URL (e.g., a specific ayah)
  Future<void> playUrl(String url) async {
    try {
      await _player.setUrl(url);
      await _player.play();
    } catch (e) {
      throw Exception('Gagal memutar audio: $e');
    }
  }

  /// Play a playlist of ayah audio URLs sequentially
  Future<void> playPlaylist(List<String> urls, {int startIndex = 0}) async {
    try {
      final sources = urls.map((url) => AudioSource.uri(Uri.parse(url))).toList();
      await _player.setAudioSources(sources, initialIndex: startIndex);
      await _player.play();
    } catch (e) {
      throw Exception('Gagal memutar playlist: $e');
    }
  }

  Future<void> pause() async => await _player.pause();
  Future<void> resume() async => await _player.play();
  Future<void> stop() async => await _player.stop();
  Future<void> seekTo(Duration position) async => await _player.seek(position);

  Future<void> seekToNext() async {
    if (_player.hasNext) {
      await _player.seekToNext();
    }
  }

  Future<void> seekToPrevious() async {
    if (_player.hasPrevious) {
      await _player.seekToPrevious();
    }
  }

  Future<void> dispose() async => await _player.dispose();
}
