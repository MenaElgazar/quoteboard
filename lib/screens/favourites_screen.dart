import 'package:flutter/material.dart';
import '../models/quote.dart';
import '../widgets/empty_state.dart';


class FavouritesScreen extends StatefulWidget {
  final List<Quote> favourites;
  final void Function(String id) onRemove;

  const FavouritesScreen({
    super.key,
    required this.favourites,
    required this.onRemove,
  });

  @override
  State<FavouritesScreen> createState() => _FavouritesScreenState();
}

class _FavouritesScreenState extends State<FavouritesScreen> {
  
  late final List<Quote> _items;

  @override
  void initState() {
    super.initState();
    _items = List.from(widget.favourites);
  }

  void _remove(Quote quote) {
    setState(() => _items.removeWhere((q) => q.id == quote.id));
    widget.onRemove(quote.id); // keep parent in sync
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: const Text('Removed from favourites'),
          duration: const Duration(seconds: 1),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surfaceContainerLowest,
      appBar: AppBar(
        title: const Text('Favourites'),
        centerTitle: false,
        forceMaterialTransparency: true,
      ),
      body: SafeArea(
        child: _items.isEmpty
            ? const EmptyState(
                icon: Icons.favorite_border_rounded,
                title: 'No favourites yet',
                subtitle: 'Tap the Save button on any quote to keep it here.',
              )
            : LayoutBuilder(
                builder: (context, constraints) {
                  final isWide = constraints.maxWidth >= 600;
                  final hPad = isWide ? (constraints.maxWidth - 520) / 2 : 16.0;

                  return ListView.separated(
                    padding: EdgeInsets.symmetric(
                      horizontal: hPad,
                      vertical: 16,
                    ),
                    itemCount: _items.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final quote = _items[index];
                      return _FavouriteCard(
                        quote: quote,
                        onRemove: () => _remove(quote),
                      );
                    },
                  );
                },
              ),
      ),
    );
  }
}

class _FavouriteCard extends StatelessWidget {
  final Quote quote;
  final VoidCallback onRemove;

  const _FavouriteCard({required this.quote, required this.onRemove});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme   = Theme.of(context).textTheme;

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 8, 16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Heart icon
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Icon(
                Icons.favorite_rounded,
                color:const Color.fromARGB(255, 35, 21, 74),
                size: 18,
              ),
            ),
            const SizedBox(width: 12),

            
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    quote.text,
                    style: textTheme.bodyMedium?.copyWith(
                      height: 1.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '— ${quote.author}',
                    style: textTheme.labelMedium?.copyWith(
                      color: colorScheme.primary,
                    ),
                  ),
                ],
              ),
            ),

            // Remove button
            IconButton(
              icon: const Icon(Icons.close_rounded, size: 18),
              tooltip: 'Remove',
              onPressed: onRemove,
              color: colorScheme.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );
  }
}