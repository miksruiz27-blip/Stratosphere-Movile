import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class CharacterNotifier extends StateNotifier<int> {
  static const _storage = FlutterSecureStorage();
  static const _key = 'selected_character';

  CharacterNotifier() : super(0) {
    _load();
  }

  Future<void> _load() async {
    final saved = await _storage.read(key: _key);
    if (saved != null) state = int.tryParse(saved) ?? 0;
  }

  Future<void> select(int index) async {
    state = index;
    await _storage.write(key: _key, value: index.toString());
  }
}

final selectedCharacterProvider =
    StateNotifierProvider<CharacterNotifier, int>((_) => CharacterNotifier());
