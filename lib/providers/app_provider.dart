import 'package:english_words/english_words.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:learn_riverpod/providers/model/app_state.dart';

class AppNotifier extends Notifier<AppState> {
  @override
  AppState build() {
    return AppState(current: WordPair.random(), favorites: []);
  }

  void getNext() {
    state = state.copyWith(current: WordPair.random());
  }

  void toggleFav() {
    if (state.favorites.contains(state.current)) {
      state = state.copyWith(
        favorites: state.favorites
            .where((fav) => fav != state.current)
            .toList(),
      );
    } else {
      state = state.copyWith(favorites: [...state.favorites, state.current]);
    }
  }

  void removeFav(WordPair pair) {
    state = state.copyWith(
      favorites: state.favorites.where((item) => item != pair).toList(),
    );
  }

  void undoFav(WordPair pair) {
    state = state.copyWith(favorites: [...state.favorites, pair]);
  }
}

final appProvider = NotifierProvider.autoDispose<AppNotifier, AppState>(
  AppNotifier.new,
);
