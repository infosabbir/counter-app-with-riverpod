import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:learn_riverpod/pages/favorite_page.dart';
import 'package:learn_riverpod/pages/generator_page.dart';
import 'package:learn_riverpod/providers/index_provider.dart';
import 'package:learn_riverpod/providers/theme_provider.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final page = switch (ref.watch(indexProvider)) {
      0 => GeneratorPage(),
      1 => FavoritePage(),
      (_) => GeneratorPage(),
    };

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Namer App'),
        actions: [
          Switch(
            value: ref.watch(themeProvider),
            onChanged: (value) =>
                ref.read(themeProvider.notifier).state = value,
          ),
        ],
      ),
      body: Row(
        children: [
          NavigationRail(
            onDestinationSelected: (value) {
              ref.read(indexProvider.notifier).state = value;
            },
            destinations: [
              NavigationRailDestination(
                icon: Icon(Icons.home),
                label: Text('Home'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.favorite),
                label: Text('Favorite'),
              ),
            ],
            selectedIndex: ref.watch(indexProvider),
          ),
          Expanded(
            child: Container(
              color: Theme.of(context).colorScheme.primaryContainer,
              child: page,
            ),
          ),
        ],
      ),
    );
  }
}
