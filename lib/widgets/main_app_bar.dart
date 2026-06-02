import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:learn_riverpod/providers/theme_provider.dart';

class MainAppBar extends ConsumerWidget
    implements PreferredSizeWidget {
  const MainAppBar({super.key, required this.appbarTitleText});

  final String appbarTitleText;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeValue = ref.watch(themeProvider);
    final themeState = ref.read(themeProvider.notifier);

    return AppBar(
      title: Text(appbarTitleText),
      actions: [
        
        Padding(
          padding: const EdgeInsets.all(12.0),
          child: switchTheme(themeValue, themeState),
        )],
    );
  }

  Switch switchTheme(
    bool themeValue,
    StateController<bool> themeState,
  ) {
    return Switch(
      value: themeValue,
      onChanged: (value) => themeState.state = value,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
