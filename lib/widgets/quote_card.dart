import 'package:flutter/material.dart';
import '../models/quote.dart';

/// Displays the current [quote] in a styled card.
/// Purely presentational — receives data, emits nothing.
class QuoteCard extends StatelessWidget {
  final Quote quote;
  final int current;   // e.g. 3
  final int total;     // e.g. 10

  const QuoteCard({
    super.key,
    required this.quote,
    required this.current,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme   = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            colorScheme.primaryContainer,
            colorScheme.secondaryContainer,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: colorScheme.primary.withAlpha((.12*255).toInt()),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: colorScheme.primary.withAlpha((.12*255).toInt()),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '$current / $total',
              style: textTheme.labelSmall?.copyWith(
                color: colorScheme.primary,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.8,
              ),
            ),
          ),
          const SizedBox(height: 20),

          
          Text(
            '"',
            style: textTheme.displayMedium?.copyWith(
              color: colorScheme.primary,
              height: 0.6,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),

          
          Text(
            quote.text,
            style: textTheme.titleLarge?.copyWith(
              color: colorScheme.onPrimaryContainer,
              fontWeight: FontWeight.w500,
              height: 1.55,
            ),
          ),
          const SizedBox(height: 24),

          
          Row(
            children: [
              Container(
                width: 28,
                height: 2,
                decoration: BoxDecoration(
                  color: colorScheme.primary,
                  borderRadius: BorderRadius.circular(1),
                ),
              ),
              const SizedBox(width: 10),
              Flexible(
                child: Text(
                  quote.author,
                  style: textTheme.labelLarge?.copyWith(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.4,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}