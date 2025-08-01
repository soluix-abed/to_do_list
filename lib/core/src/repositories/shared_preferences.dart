

import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class SharedPrefRepository<T>{
  const SharedPrefRepository({required this.key,});

  final String key;
  @protected
  Future<SharedPreferences> get prefs => SharedPreferences.getInstance();

  Future<T?> readValue();
  Future<void> setValue(T value);
  Future<void> deleteValue() async{
    await(await prefs).remove(key);
  }
}

abstract class StringPrefRepository extends SharedPrefRepository<String>{
  StringPrefRepository({required super.key});

  @override
  Future<String?> readValue() async {
    // TODO: implement readValue
    final value =(await prefs).getString(key);
    print('reading value $value from key $key');
    return value;
  }

  @override
  Future<void> setValue(String value) async{
    await (await prefs).setString(key, value);
  }
}