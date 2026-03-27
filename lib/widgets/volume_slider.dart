import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class VolumeSlider extends StatelessWidget {
  final double value;
  final ValueChanged<double> onChanged;

  const VolumeSlider({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(Icons.volume_down_rounded, color: AppColors.maroon.withOpacity(0.7)),
        Expanded(
          child: SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: AppColors.maroon,
              inactiveTrackColor: AppColors.maroon.withOpacity(0.15),
              thumbColor: AppColors.gold,
              overlayColor: AppColors.gold.withOpacity(0.15),
              trackHeight: 6,
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 10),
            ),
            child: Slider(
              value: value,
              onChanged: onChanged,
            ),
          ),
        ),
        Icon(Icons.volume_up_rounded, color: AppColors.maroon.withOpacity(0.7)),
      ],
    );
  }
}
