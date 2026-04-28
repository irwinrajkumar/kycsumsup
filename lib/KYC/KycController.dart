// ignore_for_file: avoid_print, file_names

import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:kycsumsup/Utils/Custom%20Widgets/custom%20Toast%20Message.dart';
import 'KycApi.dart';

class KycController with ChangeNotifier {

  // varaibles & List for kycDescription

  String kycAccessToken = "";
  String kycStatus = "";
  List<String> kycDescription = [
    "not_verified",
    "verified",
    "rejected",
    "Pending"
  ];
  //Booleans for loader and kyc status
  bool isLoading = false;
  bool isKycVerified = false;

  // final apiService = KycAPI();
  KycAPI kycAPI = KycAPI();
  TextEditingController firstNameTextFiled = TextEditingController();
//set loader
  loader(bool value) {
    isLoading = value;

    notifyListeners();
  }
///check kyc status
  void kycDismissed(BuildContext context) {
    getKycDetails(context);
  }
//API call for get kyc access token
  Future getKycAccessToken(BuildContext context) async {
    loader(true);
    await kycAPI.getKycAccessToken().then((value) {
      loader(false);
      final parsed = json.decode(value.toString());
      if (parsed['status'] == true) {
        kycAccessToken = parsed['data']['newAccessToken'].toString();
        print('objectkycAccessToken$kycAccessToken');
        notifyListeners();
      } else {
        var errorMessage = "";
        List<String> keyList = <String>[
          'error',
        ];
        for (var key in keyList) {
          if (parsed['data'].toString().contains(key)) {
            errorMessage += parsed['data'][key]
                .toString()
                .replaceAll('[', '')
                .replaceAll(']', '');
          }
        }
        CustomToast.show(
          msg: errorMessage.toString(),
          context: context,
        );
        // customErrorDialog(errorMessage, context);
      }
    }).catchError((e) {
      loader(false);
      // CustomToast.show(
      //   msg: e.toString(),
      //   context: context,
      // );
      // customErrorDialog(e.toString(), context);
    });
  }

//API call for get kyc details
  Future getKycDetails(BuildContext context) async {
    loader(true);

    await kycAPI.getKycDetails().then((value) {
      loader(false);

      final parsed = json.decode(value.toString());
      print('object KycDetails$parsed');
      if (parsed['status'] == true) {
        if (parsed['data']['status'] == 0) {
          isKycVerified = false;
          kycStatus = kycDescription[0];
        } else if (parsed['data']['status'] == 1) {
          isKycVerified = true;
          kycStatus = kycDescription[1];
        } else if (parsed['data']['status'] == 2) {
          isKycVerified = false;
          kycStatus = kycDescription[2];
        } else if (parsed['data']['status'] == 3) {
          isKycVerified = false;
          kycStatus = kycDescription[3];
        }
        notifyListeners();
      } else {
        var errorMessage = "";
        List<String> keyList = <String>[
          'error',
        ];
        for (var key in keyList) {
          if (parsed['data'].toString().contains(key)) {
            errorMessage += parsed['data'][key]
                .toString()
                .replaceAll('[', '')
                .replaceAll(']', '');
          }
        }
        // CustomToast.show(
        //   msg: errorMessage,
        //   context: context,
        // );
        // customErrorDialog(errorMessage, context);
      }
    }).catchError((e) {
      loader(false);
      print('Kycstsdsf$e');
      // CustomToast.show(
      //   msg: e.toString(),
      //   context: context,
      // );
      // customErrorDialog(e.toString(), context);
    });
  }
}
