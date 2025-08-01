
import 'package:to_do_list/app/repositories/app_settings.dart';
import 'package:to_do_list/core/src/repositories/shared_preferences.dart';

import '../../core/src/repositories/secure_storages.dart';

class AppSettingCache implements IUsernameCache{

  AppSettingCache();
  late final SecureRepository<String> _usernameCache = UsernameCache();

  @override
  Future<String?> get username => _usernameCache.readValue();

  @override
  Future<void> updateUsername(String username) async{
    // TODO: implement updateUsername
    await _usernameCache.setValue(username);
  }
  Future<void>reset() async{
    await _usernameCache.delete();
  }

}

