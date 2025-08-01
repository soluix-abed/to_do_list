
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/src/bloc/general/app_bloc.dart';
import '../repositories/app_settings.dart';
import '../repositories/secure_storage.dart';

extension ExContent on BuildContext{
  AppSettingCache get settingCache => read<AppSettingCache>();
  UsernameTracker get usernameCache => read<UsernameTracker>();
  void appSettingReset({String? debugReason,}) {
    read<AppBloc>().add(
      AppEvent.sessionInvalidate(
        reset: true,
      ),
    );
    read<AppSettingCache>().reset();
  }
}