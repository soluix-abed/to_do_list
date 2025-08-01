
import 'dart:io';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

abstract class SecureRepository<T> {

  const SecureRepository(this.key,);

  final String key;

  static const androidStorageOptions = AndroidOptions(
    encryptedSharedPreferences: true,
  );

  static const FlutterSecureStorage storage = FlutterSecureStorage(
    aOptions: androidStorageOptions,
  );

  Future<T?> readValue();

  Future<void> setValue(T value,);

  Future<void> delete() async {
    try {
      await storage.delete(
        key: key,
        aOptions: SecureRepository.androidStorageOptions,
      );
      // debugLog('Deleted [$key]', name: '$runtimeType.delete',);
    } catch (_) {
      // debugErrorLog(_, name: '$runtimeType.delete.error',);
    }
  }
}

abstract class RawSecureRepository extends SecureRepository<String>{
  RawSecureRepository(super.key);
  String? _value;

  @override
  Future<String?> readValue() async {
    if (_value == null) {
      try {
        _value = await SecureRepository.storage.read(
          key: key,
          aOptions: SecureRepository.androidStorageOptions,
        );
      }catch(_){

      }
    }
    return _value;
  }

  @override
  Future<void> setValue(String value) async{
    if(value.trim().isEmpty){
      return;
    };
    try{
      await SecureRepository.storage.write(
        key: key,
        value: value,
        aOptions: SecureRepository.androidStorageOptions,
      );
      _value = value;
    }catch(_){

    }
  }

  @override
  Future<void> delete() async {
    _value = null;
    if(Platform.isIOS){
      try {
        await SecureRepository.storage.write(
          key: key, value: 'ios_no_token',
        );
      } catch (_) {
      }
    }
    await super.delete();
  }
}

abstract class IUsernameCache {

  Future<String?> get username;

  Future<void> updateUsername(String username,);
}