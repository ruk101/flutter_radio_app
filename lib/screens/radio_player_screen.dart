import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

import '../theme/app_theme.dart';
import '../theme/app_colors.dart';
import '../widgets/radio_logo.dart';
import '../widgets/player_controls.dart';
import '../widgets/premium_drawer.dart';

// ✅ Import the global handler
import '../main.dart';

class RadioPlayerScreen extends StatefulWidget {
  const RadioPlayerScreen({super.key});

  @override
  State<RadioPlayerScreen> createState() => _RadioPlayerScreenState();
}

class _RadioPlayerScreenState extends State<RadioPlayerScreen>
    with SingleTickerProviderStateMixin {
  bool _isPlaying = false;
  bool _isBuffering = false;
  double _volume = 0.8;
  int? _sleepTimerMinutes;
  DateTime? _sleepTimerEndTime;
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    // Fade-in animation
    _fadeController = AnimationController(
      duration: AppTheme.animationMedium,
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOut,
    );
    _fadeController.forward();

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

    // Check sleep timer every second
    _startSleepTimerCheck();
  }

  void _startSleepTimerCheck() {
    Future.delayed(const Duration(seconds: 1), () {
      if (!mounted) return;

      if (_sleepTimerEndTime != null) {
        final now = DateTime.now();
        if (now.isAfter(_sleepTimerEndTime!)) {
          // Timer finished - stop playback
          _stop();
          setState(() {
            _sleepTimerMinutes = null;
            _sleepTimerEndTime = null;
          });
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text('Sleep timer finished. Playback stopped.'),
              backgroundColor: AppColors.maroon,
              behavior: SnackBarBehavior.floating,
              duration: const Duration(seconds: 2),
            ),
          );
        } else {
          _startSleepTimerCheck(); // Continue checking
        }
      } else {
        _startSleepTimerCheck(); // Continue checking even if no timer
      }
    });
  }

  void _handleTimerSelected(int? minutes) {
    setState(() {
      if (minutes == null) {
        // Cancel timer
        _sleepTimerMinutes = null;
        _sleepTimerEndTime = null;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Sleep timer cancelled'),
            backgroundColor: AppColors.maroon,
            behavior: SnackBarBehavior.floating,
            duration: const Duration(seconds: 2),
          ),
        );
      } else {
        // Set new timer
        _sleepTimerMinutes = minutes;
        _sleepTimerEndTime = DateTime.now().add(Duration(minutes: minutes));
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Sleep timer set for $minutes minutes'),
            backgroundColor: AppColors.maroon,
            behavior: SnackBarBehavior.floating,
            duration: const Duration(seconds: 2),
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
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

  Future<void> _handleVolumeChange(double volume) async {
    setState(() => _volume = volume);
    await radioHandler.setVolume(volume);
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final gradientHeight = screenHeight * 0.45; // Responsive gradient height

    return Scaffold(
      drawer: PremiumDrawer(
        activeTimerMinutes: _sleepTimerMinutes,
        onTimerSelected: _handleTimerSelected,
      ),
      appBar: AppBar(
        backgroundColor: AppColors.maroon,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
        title: const Text(
          'SUPREME RADIO',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            letterSpacing: 1.2,
          ),
        ),
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: Stack(
          children: [
            // Responsive gradient background
            Container(
              height: gradientHeight,
              decoration: BoxDecoration(
                gradient: AppTheme.maroonGradient,
              ),
            ),

            SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppTheme.spacingLG,
                  vertical: AppTheme.spacingMD,
                ),
                child: Column(
                  children: [
                    SizedBox(height: AppTheme.spacingMD),

                    // Logo section with improved spacing
                    const RadioLogo(),
                    SizedBox(height: AppTheme.spacingXL),

                    // Status section with improved typography
                    Text(
                      'Listen Live',
                      style: AppTheme.headingMedium.copyWith(
                        color: Colors.black87,
                      ),
                    ),
                    SizedBox(height: AppTheme.spacingXS),

                    // Status indicator with smooth transitions
                    AnimatedSwitcher(
                      duration: AppTheme.animationFast,
                      transitionBuilder: (child, animation) {
                        return FadeTransition(
                          opacity: animation,
                          child: SlideTransition(
                            position: Tween<Offset>(
                              begin: const Offset(0, 0.2),
                              end: Offset.zero,
                            ).animate(animation),
                            child: child,
                          ),
                        );
                      },
                      child: Text(
                        _isBuffering
                            ? 'Buffering...'
                            : (_isPlaying ? 'Now Playing' : 'Paused'),
                        key: ValueKey<String>(
                          _isBuffering
                              ? 'buffering'
                              : (_isPlaying ? 'playing' : 'paused'),
                        ),
                        style: AppTheme.bodyLarge.copyWith(
                          color: AppColors.maroon.withOpacity(0.85),
                        ),
                      ),
                    ),

                    const Spacer(flex: 2),

                    // Premium player controls
                    PlayerControls(
                      isPlaying: _isPlaying,
                      isBuffering: _isBuffering,
                      volume: _volume,
                      onPlayPause: _togglePlay,
                      onStop: _stop,
                      onVolumeChanged: _handleVolumeChange,
                    ),

                    const Spacer(flex: 1),

                    SizedBox(height: AppTheme.spacingLG),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
