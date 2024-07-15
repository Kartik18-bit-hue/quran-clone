class AppData {
  static final AppData _appData = AppData._internal();

  bool isPro = false;
  String appUserID = '';

  factory AppData() {
    return _appData;
  }
  AppData._internal();

  void changeRole(value) {
    isPro = value;
  }

  bool getPro() {
    return isPro;
  }
}

final appData = AppData();
