import 'package:flutter/material.dart';
import '../models/quote.dart';
import '../widgets/quote_card.dart';
import '../widgets/action_bar.dart';
import 'favourites_screen.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  
  final Set<String> _favouriteIds = {};

  Quote get _currentQuote => kQuotes[_currentIndex];

  bool get _isCurrentFavourited => _favouriteIds.contains(_currentQuote.id);

  
  void _nextQuote() {
    setState(() {
      _currentIndex = (_currentIndex + 1) % kQuotes.length;
    });
  }


  void _toggleFavourite() {
    setState(() {
      if (_isCurrentFavourited) {
        _favouriteIds.remove(_currentQuote.id);
      } else {
        _favouriteIds.add(_currentQuote.id);
      }
    });

    
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            _isCurrentFavourited
                ? 'Removed from favourites'
                : 'Added to favourites ✨',
          ),
          duration: const Duration(seconds: 1),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
  }

  
  void _openFavourites() {
    final favouriteQuotes = kQuotes
        .where((q) => _favouriteIds.contains(q.id))
        .toList();

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => FavouritesScreen(
          favourites: favouriteQuotes,
          // Callback so removing a fav on that screen reflects here too
          onRemove: (id) => setState(() => _favouriteIds.remove(id)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme  = Theme.of(context).colorScheme;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: colorScheme.surfaceContainerLowest,
      appBar: AppBar(
        title: const Text('Quote Board'),
        centerTitle: false,
        forceMaterialTransparency: true,
        actions: [
          // Favourites button with badge counter
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.favorite_rounded),
                tooltip: 'Favourites',
                onPressed: _openFavourites,
              ),
              // Show count badge only when there are favourites
              if (_favouriteIds.isNotEmpty)
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    width: 16,
                    height: 16,
                    decoration: BoxDecoration(
                      color: Color.fromARGB(255, 35, 21, 74),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        '${_favouriteIds.length}',
                        style: TextStyle(
                          fontSize: 9,
                          color: colorScheme.onError,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 8),
        ],
      ),

      // ── Responsive body ─────────────────────────────────────────────
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 600;
            final hPad   = isWide ? (constraints.maxWidth - 520) / 2 : 20.0;

            return SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(hPad, screenHeight * 0.03, hPad, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Greeting
                  Text(
                    'Today\'s inspiration',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Read. Reflect. Repeat.',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),

                  SizedBox(height: screenHeight * 0.035),

                 
                  QuoteCard(
                    quote: _currentQuote,
                    current: _currentIndex + 1,
                    total: kQuotes.length,
                  ),

                  SizedBox(height: screenHeight * 0.035),

                  
                  ActionBar(
                    isFavourited: _isCurrentFavourited,
                    onNext: _nextQuote,
                    onToggleFavourite: _toggleFavourite,
                  ),

                  SizedBox(height: screenHeight * 0.04),

                  
                  _ProgressDots(
                    total: kQuotes.length,
                    current: _currentIndex,
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}



class _ProgressDots extends StatelessWidget {
  final int total;
  final int current;

  const _ProgressDots({required this.total, required this.current});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(total, (i) {
        final isActive = i == current;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: const EdgeInsets.symmetric(horizontal: 3),
          width: isActive ? 20 : 6,
          height: 6,
          decoration: BoxDecoration(
            color: isActive
                ? colorScheme.primary
                : colorScheme.outlineVariant,
            borderRadius: BorderRadius.circular(3),
          ),
        );
      }),
    );
  }
}