import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../theme/app_colors.dart';

/// Premium player controls widget combining play button and volume slider
class PlayerControls extends StatefulWidget {
  final bool isPlaying;
  final bool isBuffering;
  final double volume;
  final VoidCallback onPlayPause;
  final VoidCallback? onStop;
  final ValueChanged<double> onVolumeChanged;

  const PlayerControls({
    super.key,
    required this.isPlaying,
    required this.isBuffering,
    required this.volume,
    required this.onPlayPause,
    this.onStop,
    required this.onVolumeChanged,
  });

  @override
  State<PlayerControls> createState() => _PlayerControlsState();
}

class _PlayerControlsState extends State<PlayerControls>
    with TickerProviderStateMixin {
  // Breathing animation for the button
  late AnimationController _breathingController;
  late Animation<double> _breathingAnimation;

  // Ripple waves animation (single controller with staggered ripples)
  late AnimationController _rippleController;
  late List<Animation<double>> _rippleAnimations;

  // Glowing halo animation
  late AnimationController _haloController;
  late Animation<double> _haloAnimation;

  // Equalizer bars animation
  late AnimationController _equalizerController;
  late List<Animation<double>> _equalizerAnimations;

  bool _isPressed = false;

  @override
  void initState() {
    super.initState();

    // Enhanced breathing animation - more pronounced scale effect
    _breathingController = AnimationController(
      duration: const Duration(milliseconds: 2200),
      vsync: this,
    );
    _breathingAnimation = Tween<double>(begin: 0.98, end: 1.06).animate(
      CurvedAnimation(
        parent: _breathingController,
        curve: Curves.easeInOut,
      ),
    );

    // Premium ripple waves - expanding circles with better timing
    _rippleController = AnimationController(
      duration: const Duration(milliseconds: 2400),
      vsync: this,
    );

    // Create 3 premium ripple animations with optimized stagger
    _rippleAnimations = List.generate(3, (index) {
      return Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(
          parent: _rippleController,
          curve: Interval(
            index * 0.28, // Stagger: 0.0, 0.28, 0.56 for smoother overlap
            1.0,
            curve: Curves.easeOut,
          ),
        ),
      );
    });

    // Enhanced glowing halo animation - stronger breathing effect
    _haloController = AnimationController(
      duration: const Duration(milliseconds: 1800),
      vsync: this,
    );
    _haloAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(
        parent: _haloController,
        curve: Curves.easeInOut,
      ),
    );

    // Equalizer bars animation
    _equalizerController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    // Create 5 equalizer bar animations with staggered timing
    _equalizerAnimations = List.generate(5, (index) {
      return Tween<double>(begin: 0.3, end: 1.0).animate(
        CurvedAnimation(
          parent: _equalizerController,
          curve: Interval(
            index * 0.15, // Stagger: 0.0, 0.15, 0.30, 0.45, 0.60
            1.0,
            curve: Curves.easeInOut,
          ),
        ),
      );
    });

    // Start animations when playing
    if (widget.isPlaying) {
      _startAnimations();
    }
  }

  void _startAnimations() {
    _breathingController.repeat(reverse: true);
    _rippleController.repeat();
    _haloController.repeat(reverse: true);
    _equalizerController.repeat(reverse: true);
  }

  void _stopAnimations() {
    _breathingController.stop();
    _breathingController.reset();
    _rippleController.stop();
    _rippleController.reset();
    _haloController.stop();
    _haloController.reset();
    _equalizerController.stop();
    _equalizerController.reset();
  }

  @override
  void didUpdateWidget(PlayerControls oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isPlaying && !oldWidget.isPlaying) {
      _startAnimations();
    } else if (!widget.isPlaying && oldWidget.isPlaying) {
      _stopAnimations();
    }
  }

  @override
  void dispose() {
    _breathingController.dispose();
    _rippleController.dispose();
    _haloController.dispose();
    _equalizerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Premium Equalizer Badge
        _buildEqualizerBadge(),

        SizedBox(height: AppTheme.spacingLG),

        // Premium Play Button
        _buildPlayButton(),

        SizedBox(height: AppTheme.spacingXL),

        // Premium Volume Slider
        _buildVolumeSlider(),
      ],
    );
  }

  Widget _buildEqualizerBadge() {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppTheme.spacingMD + 4,
        vertical: AppTheme.spacingSM,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A), // Very dark background
        borderRadius: BorderRadius.circular(AppTheme.radiusFull),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
          BoxShadow(
            color: AppColors.gold.withOpacity(0.1),
            blurRadius: 8,
            spreadRadius: 0.5,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Animated equalizer bars
          SizedBox(
            height: 16,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(5, (index) {
                return AnimatedBuilder(
                  animation: _equalizerAnimations[index],
                  builder: (context, child) {
                    // Vary bar heights for visual interest
                    final baseHeights = [0.7, 1.0, 0.5, 0.9, 0.6];
                    final baseHeight = baseHeights[index];
                    final animatedHeight = widget.isPlaying
                        ? baseHeight * _equalizerAnimations[index].value
                        : baseHeight * 0.4; // Static low height when paused

                    return Container(
                      width: 3,
                      height: 16 * animatedHeight,
                      margin: EdgeInsets.symmetric(horizontal: 2),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(1.5),
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            AppColors.gold,
                            AppColors.gold.withOpacity(0.8),
                          ],
                        ),
                      ),
                    );
                  },
                );
              }),
            ),
          ),

          SizedBox(height: AppTheme.spacingXS),

          // "LISTEN LIVE" text
          Text(
            'LISTEN LIVE',
            style: AppTheme.labelSmall.copyWith(
              color: Colors.white.withOpacity(0.9),
              fontWeight: FontWeight.w600,
              letterSpacing: 1.2,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlayButton() {
    return Stack(
      alignment: Alignment.center,
      children: [
        // Premium ripple sound waves - expanding outward with enhanced visibility
        if (widget.isPlaying)
          ..._rippleAnimations.asMap().entries.map((entry) {
            final index = entry.key;
            final animation = entry.value;
            return AnimatedBuilder(
              animation: animation,
              builder: (context, child) {
                // Expand further for more dramatic effect (up to 2.2x)
                final scale = 1.0 + (animation.value * 1.2);
                // Fade out smoothly but start more visible
                final opacity = (1.0 - animation.value) * 0.7; // Max 70% opacity
                
                // Vary colors for each ring for premium look
                final ringColor = index == 0
                    ? AppColors.gold
                    : index == 1
                        ? AppColors.maroon.withOpacity(0.8)
                        : AppColors.gold.withOpacity(0.9);
                
                return Transform.scale(
                  scale: scale,
                  child: Opacity(
                    opacity: opacity,
                    child: Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: ringColor,
                          width: 3.5, // Thicker borders for premium look
                        ),
                        boxShadow: [
                          // Add subtle glow to each ring
                          BoxShadow(
                            color: ringColor.withOpacity(0.3 * opacity),
                            blurRadius: 8,
                            spreadRadius: 1,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          }),

        // Enhanced glowing halo - stronger breathing effect
        if (widget.isPlaying)
          AnimatedBuilder(
            animation: _haloAnimation,
            builder: (context, child) {
              return Container(
                width: 130,
                height: 130,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    // Outer gold glow - more intense
                    BoxShadow(
                      color: AppColors.gold.withOpacity(0.5 * _haloAnimation.value),
                      blurRadius: 35,
                      spreadRadius: 6,
                    ),
                    // Mid gold glow
                    BoxShadow(
                      color: AppColors.gold.withOpacity(0.35 * _haloAnimation.value),
                      blurRadius: 25,
                      spreadRadius: 3,
                    ),
                    // Inner maroon glow - stronger
                    BoxShadow(
                      color: AppColors.maroon.withOpacity(0.3 * _haloAnimation.value),
                      blurRadius: 20,
                      spreadRadius: 2,
                    ),
                    // Subtle ambient glow
                    BoxShadow(
                      color: AppColors.gold.withOpacity(0.2 * _haloAnimation.value),
                      blurRadius: 15,
                      spreadRadius: 1,
                    ),
                  ],
                ),
              );
            },
          ),

        // Main button with breathing animation
        GestureDetector(
          onTapDown: (_) {
            setState(() => _isPressed = true);
          },
          onTapUp: (_) {
            setState(() => _isPressed = false);
            widget.onPlayPause();
          },
          onTapCancel: () {
            setState(() => _isPressed = false);
          },
          onLongPress: widget.onStop,
          child: AnimatedBuilder(
            animation: _breathingAnimation,
            builder: (context, child) {
              // Enhanced breathing scale - more dynamic movement
              final breathingScale = widget.isPlaying
                  ? _breathingAnimation.value
                  : 1.0;
              final pressScale = _isPressed ? 0.92 : 1.0;
              final finalScale = breathingScale * pressScale;

              return Transform.scale(
                scale: finalScale,
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: AppTheme.goldGradient,
                    boxShadow: [
                      // Enhanced premium glow when playing - stronger and more visible
                      if (widget.isPlaying)
                        BoxShadow(
                          color: AppColors.gold.withOpacity(0.65 * _haloAnimation.value),
                          blurRadius: 28,
                          offset: const Offset(0, 8),
                          spreadRadius: 3,
                        ),
                      if (widget.isPlaying)
                        BoxShadow(
                          color: AppColors.gold.withOpacity(0.45),
                          blurRadius: 20,
                          offset: const Offset(0, 4),
                          spreadRadius: 2,
                        ),
                      // Base glow
                      BoxShadow(
                        color: AppColors.gold.withOpacity(0.35),
                        blurRadius: 16,
                        offset: const Offset(0, 4),
                      ),
                      // Depth shadow
                      BoxShadow(
                        color: Colors.black.withOpacity(0.18),
                        blurRadius: 14,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Container(
                      width: 76,
                      height: 76,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.maroon,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.3),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                          // Add subtle inner glow when playing
                          if (widget.isPlaying)
                            BoxShadow(
                              color: AppColors.maroon.withOpacity(0.4),
                              blurRadius: 8,
                              spreadRadius: -2,
                            ),
                        ],
                      ),
                      child: Icon(
                        widget.isPlaying
                            ? Icons.pause_rounded
                            : Icons.play_arrow_rounded,
                        size: 48,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),

        // Buffering indicator
        if (widget.isBuffering)
          Positioned(
            bottom: -8,
            child: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: AppTheme.shadowSM,
              ),
              child: const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  valueColor: AlwaysStoppedAnimation<Color>(AppColors.maroon),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildVolumeSlider() {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppTheme.spacingMD,
        vertical: AppTheme.spacingSM,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppTheme.radiusFull),
        border: Border.all(
          color: AppColors.maroon.withOpacity(0.12),
          width: 1.5,
        ),
        boxShadow: AppTheme.shadowSM,
      ),
      child: Row(
        children: [
          Icon(
            Icons.volume_down_rounded,
            color: AppColors.maroon.withOpacity(0.75),
            size: 22,
          ),
          SizedBox(width: AppTheme.spacingSM),
          Expanded(
            child: SliderTheme(
              data: SliderTheme.of(context).copyWith(
                activeTrackColor: AppColors.maroon,
                inactiveTrackColor: AppColors.maroon.withOpacity(0.12),
                thumbColor: AppColors.gold,
                overlayColor: AppColors.gold.withOpacity(0.20),
                trackHeight: 5.5,
                thumbShape: const RoundSliderThumbShape(
                  enabledThumbRadius: 11,
                  pressedElevation: 4,
                ),
                overlayShape: const RoundSliderOverlayShape(
                  overlayRadius: 20,
                ),
              ),
              child: Slider(
                value: widget.volume,
                onChanged: widget.onVolumeChanged,
              ),
            ),
          ),
          SizedBox(width: AppTheme.spacingSM),
          Icon(
            Icons.volume_up_rounded,
            color: AppColors.maroon.withOpacity(0.75),
            size: 22,
          ),
        ],
      ),
    );
  }
}
