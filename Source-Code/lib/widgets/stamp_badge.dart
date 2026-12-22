import 'package:flutter/material.dart';
import '../models/passport_stamp.dart';

class StampBadge extends StatelessWidget {
  final PassportStamp stamp;
  final VoidCallback? onTap;
  const StampBadge({super.key, required this.stamp, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.3), width: 2),
        ),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text(stamp.emoji, style: const TextStyle(fontSize: 34)),
          const SizedBox(height: 8),
          Text(stamp.title, textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 12)),
          const SizedBox(height: 4),
          Text(stamp.continent, style: TextStyle(fontSize: 10, color: Theme.of(context).colorScheme.secondary, fontWeight: FontWeight.w700)),
        ]),
      ),
    );
  }
}
