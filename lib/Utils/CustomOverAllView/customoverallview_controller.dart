import 'package:flutter/widgets.dart';
import 'package:flutter/material.dart';

class CustomOverAllViewController extends ChangeNotifier {
  bool isLoading = false;

  setLoader(bool val) {
    isLoading = val;
  }
}
