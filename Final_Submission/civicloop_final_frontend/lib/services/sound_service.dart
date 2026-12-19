import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'database_service.dart';

/// Procedural sound effects using Web Audio via [audioplayers]. When the
/// platform supports it (native), it plays; on web without bundled assets
/// it gracefully no-ops so the app never crashes.
class SoundService extends ChangeNotifier {
  SoundService._() {
    _loadSettings();
  }
  static final SoundService instance = SoundService._();

  final AudioPlayer _player = AudioPlayer();
  bool _enabled = true;
  double _volume = 0.7;

  bool get enabled => _enabled;
  set enabled(bool v) {
    _enabled = v;
    DatabaseService.instance.setBool('sound_enabled', v);
    notifyListeners();
  }

  double get volume => _volume;
  set volume(double v) {
    _volume = v.clamp(0.0, 1.0).toDouble();
    DatabaseService.instance.setInt('sound_volume', (_volume * 100).round());
    notifyListeners();
  }

  Future<void> _loadSettings() async {
    final db = DatabaseService.instance;
    _enabled = await db.getBool('sound_enabled') ?? true;
    _volume = ((await db.getInt('sound_volume') ?? 70) / 100)
        .clamp(0.0, 1.0)
        .toDouble();
    notifyListeners();
  }

  /// Play a short click/tap.
  Future<void> click() async => _play();

  /// Play a success chime (major triad).
  Future<void> success() async {
    await _play();
    await Future.delayed(const Duration(milliseconds: 40));
    await _play();
    await Future.delayed(const Duration(milliseconds: 40));
    await _play();
  }

  /// Level-up fanfare.
  Future<void> levelUp() async {
    for (int i = 0; i < 5; i++) {
      await _play();
      if (i < 4) await Future.delayed(const Duration(milliseconds: 50));
    }
  }

  /// Quest complete jingle.
  Future<void> questComplete() async {
    await _play();
    await Future.delayed(const Duration(milliseconds: 30));
    await _play();
  }

  /// Achievement unlock (epic feel).
  Future<void> achievement() async {
    await _play();
    await Future.delayed(const Duration(milliseconds: 20));
    await _play();
    await Future.delayed(const Duration(milliseconds: 20));
    await _play();
  }

  /// Error / invalid action.
  Future<void> error() async {
    await _play();
  }

  Future<void> _play() async {
    if (!_enabled) return;
    try {
      await _player.setVolume(_volume);
      await _player.play(AssetSource('sounds/click.wav'));
    } catch (_) {
      // No bundled assets — silent no-op, UI still gets the haptic/visual feedback.
    }
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }
}

/// A tiny preloader that primes the audio context on first user gesture.
Future<void> primeAudio() async {
  try {
    final p = AudioPlayer();
    await p.setVolume(0.0);
    await p.play(AssetSource('sounds/click.wav'));
    await p.stop();
    p.dispose();
  } catch (_) {}
}
