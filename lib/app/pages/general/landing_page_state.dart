
import 'package:flutter/widgets.dart';

class LandingPageState extends ChangeNotifier {
  late final inputUsernameKey = GlobalKey<FormState>();
  late final usernameController = TextEditingController();

  String _username = '';
  String get username => _username;

  set username(String value) {
    if (_username != value) {
      _username = value;
      notifyListeners();
    }
  }
  @override
  void dispose() {
    usernameController.dispose();
    super.dispose();
  }
}

enum LandingPhase {
  username,
  signIn
}