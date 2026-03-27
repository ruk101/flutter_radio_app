import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../theme/app_colors.dart';

class SleepTimerSheet extends StatelessWidget {
  final int? activeTimerMinutes;
  final Function(int?) onTimerSelected;

  const SleepTimerSheet({
    super.key,
    required this.activeTimerMinutes,
    required this.onTimerSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.7,
        minHeight: 400,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(AppTheme.radiusLG),
          topRight: Radius.circular(AppTheme.radiusLG),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 24,
            offset: const Offset(0, -8),
            spreadRadius: 2,
          ),
        ],
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Handle bar
            Container(
              margin: EdgeInsets.only(top: AppTheme.spacingSM),
              width: 48,
              height: 5,
              decoration: BoxDecoration(
                color: Colors.grey.withOpacity(0.4),
                borderRadius: BorderRadius.circular(2.5),
              ),
            ),

            SizedBox(height: AppTheme.spacingLG),

            // Title Section
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppTheme.spacingLG),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.gold.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(AppTheme.radiusSM),
                    ),
                    child: Icon(
                      Icons.timer_outlined,
                      color: AppColors.maroon,
                      size: 26,
                    ),
                  ),
                  SizedBox(width: AppTheme.spacingMD),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Sleep Timer',
                          style: AppTheme.headingMedium.copyWith(
                            color: Colors.black87,
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Stop playback automatically',
                          style: AppTheme.bodyMedium.copyWith(
                            color: Colors.grey.shade600,
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: AppTheme.spacingXL),

            // Timer Options
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppTheme.spacingLG),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildTimerOption(
                    context: context,
                    minutes: 15,
                    isActive: activeTimerMinutes == 15,
                  ),
                  SizedBox(height: AppTheme.spacingSM),
                  _buildTimerOption(
                    context: context,
                    minutes: 30,
                    isActive: activeTimerMinutes == 30,
                  ),
                  SizedBox(height: AppTheme.spacingSM),
                  _buildTimerOption(
                    context: context,
                    minutes: 45,
                    isActive: activeTimerMinutes == 45,
                  ),
                  SizedBox(height: AppTheme.spacingSM),
                  _buildTimerOption(
                    context: context,
                    minutes: 60,
                    isActive: activeTimerMinutes == 60,
                  ),
                ],
              ),
            ),

            SizedBox(height: AppTheme.spacingLG),

            // Cancel Timer Button (always visible)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppTheme.spacingLG),
              child: _buildCancelButton(context),
            ),

            SizedBox(height: AppTheme.spacingLG),
          ],
        ),
      ),
    );
  }

  Widget _buildTimerOption({
    required BuildContext context,
    required int minutes,
    required bool isActive,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          Navigator.pop(context);
          onTimerSelected(isActive ? null : minutes);
        },
        borderRadius: BorderRadius.circular(AppTheme.radiusMD),
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: AppTheme.spacingMD,
            vertical: AppTheme.spacingMD + 2,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppTheme.radiusMD),
            border: Border.all(
              color: isActive
                  ? AppColors.gold
                  : AppColors.maroon.withOpacity(0.2),
              width: isActive ? 2 : 1,
            ),
            color: isActive
                ? AppColors.gold.withOpacity(0.1)
                : Colors.grey.shade50,
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: isActive
                      ? AppColors.gold.withOpacity(0.2)
                      : AppColors.maroon.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppTheme.radiusSM),
                ),
                child: Icon(
                  Icons.access_time_rounded,
                  color: isActive ? AppColors.gold : AppColors.maroon,
                  size: 20,
                ),
              ),
              SizedBox(width: AppTheme.spacingMD),
              Expanded(
                child: Text(
                  '$minutes minutes',
                  style: AppTheme.bodyLarge.copyWith(
                    color: isActive ? AppColors.maroon : Colors.black87,
                    fontSize: 16,
                    fontWeight: isActive ? FontWeight.w700 : FontWeight.w600,
                  ),
                ),
              ),
              if (isActive)
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: AppColors.gold,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.check,
                    color: Colors.white,
                    size: 14,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCancelButton(BuildContext context) {
    final hasActiveTimer = activeTimerMinutes != null;
    
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: hasActiveTimer
            ? () {
                Navigator.pop(context);
                onTimerSelected(null);
              }
            : null,
        borderRadius: BorderRadius.circular(AppTheme.radiusMD),
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: AppTheme.spacingMD,
            vertical: AppTheme.spacingMD + 2,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppTheme.radiusMD),
            border: Border.all(
              color: hasActiveTimer
                  ? Colors.red.withOpacity(0.4)
                  : Colors.grey.withOpacity(0.2),
              width: 1,
            ),
            color: hasActiveTimer
                ? Colors.red.withOpacity(0.08)
                : Colors.grey.withOpacity(0.05),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.cancel_outlined,
                color: hasActiveTimer
                    ? Colors.red.shade700
                    : Colors.grey.shade400,
                size: 20,
              ),
              SizedBox(width: AppTheme.spacingSM),
              Text(
                'Cancel Timer',
                style: AppTheme.bodyLarge.copyWith(
                  color: hasActiveTimer
                      ? Colors.red.shade700
                      : Colors.grey.shade400,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
