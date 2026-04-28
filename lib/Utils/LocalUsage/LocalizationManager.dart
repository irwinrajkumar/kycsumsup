import 'package:flutter/material.dart';
import 'package:kycsumsup/Utils/LocalUsage/ILocalizationManager.dart';


enum LocalizationEnum {
  ENGLISH,
  TURKCE,
}

extension LocalizationExtension on LocalizationEnum {
  Locale? get translate {
    switch (this) {
      case LocalizationEnum.TURKCE:
        return LocalizationManager.instance.trLocale;
      case LocalizationEnum.ENGLISH:
        return LocalizationManager.instance.enLocale;
      default:
        return LocalizationManager.instance.enLocale;
    }
  }
}

class LocalizationManager implements ILocalizationManager {
  static LocalizationManager? _instance;
  static LocalizationManager get instance {
    _instance ??= LocalizationManager._init();
    return _instance!;
  }

  LocalizationManager._init();

  @override
  String? localePath = 'assets/locales';

  final enLocale = Locale('en');
  final trLocale = Locale('tr');

  @override
  List<Locale> get supportedLocales => [enLocale, trLocale];

  @override
  LocalizationEnum currentLocale = LocalizationEnum.ENGLISH;
}

