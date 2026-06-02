import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:learn_riverpod/providers/counter_provider.dart';
import 'package:learn_riverpod/widgets/main_app_bar.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final styl = Theme.of(context).textTheme;
    final colr = Theme.of(context).colorScheme;

    final counterValue = ref.watch(counterProvider);
    final counterState = ref.read(counterProvider.notifier);

    return Scaffold(
      appBar: MainAppBar(appbarTitleText: 'Riverpod Learning'),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Card(
              margin: EdgeInsets.all(20),
              shape: const CircleBorder(),
              color: colr.primary,
              child: SizedBox(
                width: 150,
                height: 150,
                child: Center(
                  child: Text(
                    '$counterValue',
                    style: styl.displayLarge!.copyWith(
                      color: colr.onPrimary,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 18),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                OutlinedButton(
                  onPressed: () {
                    if (counterValue > 0) counterState.state--;
                  },
                  child: Text('Decrement'),
                ),
                const SizedBox(width: 12),
                OutlinedButton(
                  onPressed: () => counterState.state++,
                  child: Text('Increment'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
