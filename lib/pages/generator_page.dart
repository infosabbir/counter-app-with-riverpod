import 'package:english_words/english_words.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:learn_riverpod/providers/app_provider.dart';

class GeneratorPage extends ConsumerWidget {
  const GeneratorPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final showState = ref.watch(appProvider);
    final changeState = ref.read(appProvider.notifier);

    final pair = showState.current;
    final icon = showState.favorites.contains(showState.current)
        ? Icons.favorite
        : Icons.favorite_border;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        BigCard(pair: pair),
        const SizedBox(height: 18.0),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton.icon(
              onPressed: () => changeState.toggleFav(),
              icon: Icon(icon),
              label: Text('Like'),
            ),
            const SizedBox(width: 12.0),
            ElevatedButton(
              onPressed: () => changeState.getNext(),
              child: Text('Next'),
            ),
          ],
        ),
      ],
    );
  }
}

class BigCard extends StatelessWidget {
  const BigCard({super.key, required this.pair});

  final WordPair pair;

  @override
  Widget build(BuildContext context) {
    final styl = Theme.of(context).textTheme;
    final colr = Theme.of(context).colorScheme;

    return Card(
      color: colr.primary,
      child: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Text(
          pair.asCamelCase,
          style: styl.displayMedium!.copyWith(color: colr.onPrimary),
        ),
      ),
    );
  }
}
