import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:learn_riverpod/providers/app_provider.dart';

class FavoritePage extends ConsumerWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final showFav = ref.watch(appProvider);
    final changeFav = ref.read(appProvider.notifier);

    final styl = Theme.of(context).textTheme;
    final colr = Theme.of(context).colorScheme;

    return showFav.favorites.isEmpty
        ? Center(
            child: Text(
              'No Favorite Yet!',
              style: styl.displaySmall!.copyWith(
                color: colr.onPrimaryContainer,
              ),
            ),
          )
        : Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(18.0),
                  child: Text(
                    'You have ${showFav.favorites.length} favorites',
                    style: styl.headlineSmall!.copyWith(
                      color: colr.onPrimaryContainer,
                    ),
                  ),
                ),
                Expanded(
                  child: ListView(
                    children: [
                      for (final pair in showFav.favorites)
                        Dismissible(
                          onDismissed: (direction) {
                            changeFav.removeFav(pair);

                            final messenger = ScaffoldMessenger.of(context);

                            messenger.showSnackBar(
                              SnackBar(
                                content: Text(
                                  '$pair is deleted!!',
                                  style: styl.titleLarge!.copyWith(
                                    color: colr.onPrimary,
                                  ),
                                ),

                                action: SnackBarAction(
                                  label: 'Undo',
                                  onPressed: () => changeFav.undoFav(pair),
                                ),
                              ),
                            );
                            Future.delayed(const Duration(seconds: 3), () {
                              messenger.hideCurrentSnackBar();
                            });
                          },
                          key: ValueKey(pair),
                          direction: DismissDirection.startToEnd,
                          background: Container(
                            color: colr.error,
                            alignment: Alignment.centerLeft,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 18.0),
                              child: Icon(Icons.delete, color: colr.onError),
                            ),
                          ),
                          child: ListTile(
                            leading: Icon(
                              Icons.favorite,
                              color: colr.onPrimaryContainer,
                            ),
                            title: Text(
                              pair.asCamelCase,
                              style: styl.titleLarge!.copyWith(
                                color: colr.onPrimaryContainer,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          );
  }
}
