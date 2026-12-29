import 'dart:async';
import 'dart:math' as math;

import 'package:get/get.dart';

class AboutController extends GetxController {
  final double totalSeconds = 112.0;
  final currentSeconds = 24.0.obs;
  final isPlaying = false.obs;
  final isMuted = false.obs;

  Timer? _timer;

  void togglePlayback() {
    if (isPlaying.value) {
      _pause();
      return;
    }

    isPlaying.value = true;
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      currentSeconds.value = math.min(currentSeconds.value + 1, totalSeconds);
      if (currentSeconds.value >= totalSeconds) _pause();
    });
  }

  void seek(double seconds) {
    currentSeconds.value = seconds.clamp(0.0, totalSeconds).toDouble();
  }

  void toggleMute() => isMuted.toggle();

  void _pause() {
    _timer?.cancel();
    _timer = null;
    isPlaying.value = false;
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}
