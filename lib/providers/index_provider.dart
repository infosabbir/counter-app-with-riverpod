import 'package:flutter_riverpod/legacy.dart';

final indexProvider = StateProvider.autoDispose<int>((ref) {
  return 0;
});
