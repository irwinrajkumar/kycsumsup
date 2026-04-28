import 'package:flutter/material.dart';
import 'LocalizationManager.dart';


abstract class ILocalizationManager {
  String? localePath;
  List<Locale> get supportedLocales;
  LocalizationEnum currentLocale = LocalizationEnum.ENGLISH;
}