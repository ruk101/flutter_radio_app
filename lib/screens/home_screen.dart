import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

import '../theme/app_colors.dart';
import '../widgets/radio_logo.dart';
import '../widgets/play_button.dart';
import '../widgets/volume_slider.dart';

// ✅ Import the global handler
import '../main.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isPlaying = false;
  bool _isBuffering = false;
  double _volume = 0.8;

  @override
  void initState() {
    super.initState();

    // Set initial volume
    radioHandler.setVolume(_volume);

    // Listen to playback state for UI updates
    radioHandler.playerStateStream.listen((state) {
      final processing = state.processingState;

      if (!mounted) return;
      setState(() {
        _isPlaying = state.playing;
        _isBuffering = processing == ProcessingState.loading ||
            processing == ProcessingState.buffering;
      });
    });
  }

  Future<void> _togglePlay() async {
    if (_isPlaying) {
      await radioHandler.pause();
    } else {
      await radioHandler.play();
    }
  }

  Future<void> _stop() async {
    await radioHandler.stop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const Drawer(), // we can build menu later
      appBar: AppBar(
        backgroundColor: AppColors.maroon,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'SUPREME RADIO',
          style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 1),
        ),
      ),
      body: Stack(
        children: [
          // top soft gradient
          Container(
            height: 320,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppColors.maroon.withOpacity(0.18),
                  Colors.white,
                ],
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
              child: Column(
                children: [
                  const SizedBox(height: 18),
                  const RadioLogo(),
                  const SizedBox(height: 18),

                  const Text(
                    'Listen Live',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    _isBuffering
                        ? 'Buffering...'
                        : (_isPlaying ? 'Now Playing' : 'Paused'),
                    style: TextStyle(
                      color: AppColors.maroon.withOpacity(0.75),
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const Spacer(),

                  PlayButton(
                    isPlaying: _isPlaying,
                    isBuffering: _isBuffering,
                    onTap: _togglePlay,
                    onLongPressStop: _stop,
                  ),

                  const SizedBox(height: 28),

                  VolumeSlider(
                    value: _volume,
                    onChanged: (v) async {
                      setState(() => _volume = v);
                      await radioHandler.setVolume(v);
                    },
                  ),

                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
