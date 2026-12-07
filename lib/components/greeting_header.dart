import 'package:flutter/material.dart';
import 'app_tokens.dart';
import 'status_badge.dart';

/// Greeting row with salutation, user name, and live status badge.
class GreetingHeader extends StatelessWidget {
  const GreetingHeader({
    super.key,
    required this.greeting,
    required this.userName,
    this.badgeLabel = 'Live',
    this.badgeTone = StatusBadgeTone.success,
    this.showBadge = true,
  });

  final String greeting;
  final String userName;
  final String badgeLabel;
  final StatusBadgeTone badgeTone;
  final bool showBadge;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                greeting,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.bodyRegular,
              ),
              const SizedBox(height: 2),
              Text(
                userName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.displayPageTitle,
              ),
            ],
          ),
        ),
        if (showBadge) ...[
          const SizedBox(width: 12),
          StatusBadge(label: badgeLabel, tone: badgeTone),
        ],
      ],
    );
  }
}
