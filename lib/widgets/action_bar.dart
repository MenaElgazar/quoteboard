import 'package:flutter/material.dart';


class ActionBar extends StatelessWidget {
  final bool isFavourited;
  final VoidCallback onNext;
  final VoidCallback onToggleFavourite;

  const ActionBar({
    super.key,
    required this.isFavourited,
    required this.onNext,
    required this.onToggleFavourite,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      children: [
        
        Expanded(
          child: OutlinedButton.icon(
            onPressed: onToggleFavourite,
            icon: Icon(
              isFavourited ? Icons.favorite_rounded : Icons.favorite_border_rounded,
              color: isFavourited ? Color.fromARGB(255, 63, 42, 121) : null,
            ),
            label: Text(isFavourited ? 'Saved' : 'Save'),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              side: BorderSide(
                color: isFavourited
                    ? Color.fromARGB(255, 35, 21, 74)
                    : colorScheme.outline,
              ),
              foregroundColor: isFavourited ? Color.fromARGB(255, 35, 21, 74) : null,
            ),
          ),
        ),
        const SizedBox(width: 12),

        
        Expanded(
          flex: 2,
          child: FilledButton.icon(
            onPressed: onNext,
            icon: const Icon(Icons.arrow_forward_rounded),
            label: const Text('Next Quote'),
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
        ),
      ],
    );
  }
}