

import 'package:to_do_list/core/src/repositories/shared_preferences.dart';

import '../../core/src/repositories/secure_storages.dart';

class UsernameTracker extends SharedPrefRepository<String>{
  const UsernameTracker()
      :super(
        key: "x-my-todo-first-install-username"
      );

  @override
  Future<String?> readValue() async {
    // TODO: implement readValue
    return (await prefs).getString(key);
  }

  @override
  Future<void> setValue(String value) async {
    (await prefs).setString(key, value);
  }

}

class UsernameCache extends RawSecureRepository {
  UsernameCache()
      : super(
    'x-my-todo-username',
  );
}