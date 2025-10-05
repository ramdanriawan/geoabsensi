import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:jiffy/jiffy.dart';

class LocaleCustom {
  final Locale locale;
  final String country;

  const LocaleCustom(this.country, this.locale);
}

class LocaleService extends GetxService {
  LocaleService() {
    GetStorage().listenKey(userSelectedLocaleStorageKey, (value) {
      setCurrentLocale(value.toString(), saveToLocale: false);
    });
  }

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();

    LocaleService();
  }

  var localeList = [
    const LocaleCustom("Indonesia", Locale("id", "ID")),
    const LocaleCustom("English", Locale("en", "US")),
  ];

  final _currentLocale = Get.deviceLocale.obs;
  final _defaultLocale = const Locale("id", "ID");
  static String userSelectedLocaleStorageKey = "user_selected_locale";
  String?
      _userSelectedLocale; // karena object locale tidak bisa disimpan makanya simpan variable string

  List<LocaleCustom> getLocaleList() {
    return localeList;
  }

  _setUserSelectedLocaleToStorage(String value) {
    _userSelectedLocale = value;

    GetStorage().write(userSelectedLocaleStorageKey, value);
  }

  setCurrentLocale(dynamic code, {bool saveToLocale = true}) async {
    if (code is Locale) {
      _currentLocale.value = code;
    } else if (code.contains("_")) {
      String languageCode = code.split("_")[0];
      String countryCode = code.split("_")[1];

      _currentLocale.value = Locale(languageCode, countryCode);
    } else {
      _currentLocale.value = Locale(code);
    }

    restartAppUsingNewLocale();

    if (saveToLocale) {
      _setUserSelectedLocaleToStorage(_currentLocale.value.toString());
    }
  }

  // locale harus sudah pernah di set dulu
  restartAppUsingNewLocale() {
    Jiffy.setLocale(_currentLocale.value!.languageCode.split("_")[0]);
    Get.updateLocale(_currentLocale.value!);
  }

  Locale getCurrentLocale() {
    // return berupaa current locale atau juga bisa locale yang udah di pilih user
    _userSelectedLocale =
        GetStorage().read<String?>(userSelectedLocaleStorageKey);

    if (_userSelectedLocale == null) {
      return getDefaultLocale();
    }

    return Locale(_userSelectedLocale!);
  }

  Locale getDefaultLocale() {
    return _defaultLocale;
  }

  //TODO: Implement LocaleService

  final count = 0.obs;

  void increment() => count.value++;
}
