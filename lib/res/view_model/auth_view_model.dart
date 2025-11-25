import 'package:flutter/foundation.dart';
import 'package:game_on/model/user_model.dart';
import 'package:game_on/res/repo/auth_repo.dart';
import 'package:game_on/res/view_model/user_view_model.dart';
import 'package:game_on/utils/routes/routes_name.dart';
import 'package:game_on/utils/utils.dart';
import 'package:game_on/view/home/rummy/call_break/view_model/services/game_service_view_model.dart';
import 'package:provider/provider.dart';

import '../../material_imports.dart';

class AuthViewModel with ChangeNotifier {
  final _authRepo = AuthRepository();

  bool _otpLoading = false;

  bool get otpLoading => _otpLoading;

  setOtpLoading(bool value) {
    _otpLoading = value;
    notifyListeners();
  }

  ///SentOtpApi
  Future<void> sentOtpApi(dynamic phoneNumber, context) async {
    _authRepo.sentOtpApi(phoneNumber).then((value) {
      setOtpLoading(true);
      if (value["error"] == "200") {
        setOtpLoading(false);
        Utils.flushBarSuccessMessage(value["msg"], context);
      } else {
        setOtpLoading(false);
        Utils.flushBarErrorMessage(value["msg"], context);
      }
    }).onError((error, stackTrace) {
      setOtpLoading(false);
      if (kDebugMode) {
        print('error: $error');
      }
    });
  }

  bool _verifyLoading = false;

  bool get verifyLoading => _verifyLoading;

  setVerifyLoading(bool value) {
    _verifyLoading = value;
    notifyListeners();
  }

  bool _isOtpVerified = false;

  bool get isOtpVerified => _isOtpVerified;

  setIsOtpVerified(bool value) {
    _isOtpVerified = value;
    notifyListeners();
  }

  ///VerifyOtp
  Future<void> verifyOtpApi(dynamic phoneNumber, dynamic data, context) async {
    _authRepo.verifyOtpApi(phoneNumber, data).then((value) {
      setVerifyLoading(true);
      if (value["error"] == "200") {
        setVerifyLoading(false);
        Utils.flushBarSuccessMessage(value["msg"], context);
        setIsOtpVerified(true);
      } else {
        setVerifyLoading(false);
        Utils.flushBarErrorMessage(value["msg"], context);
      }
    }).onError((error, stackTrace) {
      setVerifyLoading(false);
      if (kDebugMode) {
        print('error: $error');
      }
    });
  }

  ///RegisterApi

  bool _regLoading = false;

  bool get regLoading => _regLoading;

  setRegLoading(bool value) {
    _regLoading = value;
    notifyListeners();
  }

  Future<void> registerApi(dynamic identity, dynamic password, dynamic email,
      dynamic referralCode, dynamic countryCode, context) async
  {
    final authUser = Provider.of<GameServiceViewModel>(context, listen: false);
    Map data = {
      "mobile": identity,
      "password": password,
      "email": email,
      "referral_code": referralCode,
      "country_code": countryCode
    };
    _authRepo.registerApi(data).then((value) {
      setRegLoading(true);
      if (value["status"] == 200) {
        setRegLoading(false);
        final userPref = Provider.of<UserViewModel>(context, listen: false);
        userPref.saveUser(value['id']);
        authUser.setUserId(value['id'].toString());
        Navigator.pushReplacementNamed(context, RoutesName.bottomNavBar);
        Utils.flushBarSuccessMessage(value["message"], context);
      } else if (value["status"] == 400) {
        setRegLoading(false);
        Utils.flushBarErrorMessage(value["message"], context);
      } else {
        setRegLoading(false);
        Utils.flushBarErrorMessage(value["message"], context);
      }
    }).onError((error, stackTrace) {
      setRegLoading(false);
      if (kDebugMode) {
        print('error: $error');
      }
    });
  }

  ///loginApi
  bool _loading = false;

  bool get loading => _loading;

  setLoading(bool value) {
    _loading = value;
    notifyListeners();
  }

  UserModel? _loginResponse;

  UserModel? get loginResponse => _loginResponse;

  Future<void> loginApi(dynamic phoneNumber, dynamic password, context) async {
    final authUser = Provider.of<GameServiceViewModel>(context, listen: false);
    Map data = {
      "identity": phoneNumber,
      "password": password,
    };
    _authRepo.loginApi(data).then((value) {
      setLoading(true);
      if (value["status"] == "200") {
        setLoading(false);
        Utils.flushBarSuccessMessage(value['message'], context);
        final userPref = Provider.of<UserViewModel>(context, listen: false);
        userPref.saveUser(value['id']);
        authUser.setUserId(value['id'].toString());
        Navigator.pushReplacementNamed(context, RoutesName.bottomNavBar);
      } else {
        setLoading(false);
        Utils.flushBarErrorMessage(value["message"], context);
      }
    }).onError((error, stackTrace) {
      setRegLoading(false);
      if (kDebugMode) {
        print('error: $error');
      }
    });
  }

  ///forgetPasswordApi
  bool _forgetLoading = false;

  bool get forgetLoading => _forgetLoading;

  setForgetLoading(bool value) {
    _forgetLoading = value;
    notifyListeners();
  }

  Future<void> forgetPassApi(
      dynamic mobile, dynamic password, dynamic newPassword, context) async {
    Map data = {
      "mobile": mobile,
      "password": password,
      "confirm_password": newPassword
    };
    _authRepo.forgetPassApi(data).then((value) {
      setForgetLoading(true);
      if (value["status"] == 200) {
        setForgetLoading(false);
        Utils.flushBarSuccessMessage(value['message'], context);
        Navigator.pushNamed(context, RoutesName.loginScreen);
      } else {
        setForgetLoading(false);
        Utils.flushBarErrorMessage(value["message"], context);
      }
    }).onError((error, stackTrace) {
      setForgetLoading(false);
      if (kDebugMode) {
        print('error: $error');
      }
    });
  }

  ///changePasswordApi
  bool _changeLoading = false;

  bool get changeLoading => _changeLoading;

  setChangeLoading(bool value) {
    _changeLoading = value;
    notifyListeners();
  }

  Future<void> changePasswordApi(dynamic oldPass,
      dynamic newPass, dynamic confirmPass, context) async {
    UserViewModel userProvider = UserViewModel();
    UserModel user = await userProvider.getUser();
    String userId = user.id.toString();
    Map data = {
      "userid": userId,
      "old_password": oldPass,
      "new_password": newPass,
      "confirm_password": confirmPass
    };
    _authRepo.changePasswordApi(data).then((value) {
      setChangeLoading(true);
      if (value["status"] == 200) {
        setForgetLoading(false);
        Utils.flushBarSuccessMessage(value["msg"], context);
      } else {
        setChangeLoading(false);
        Utils.flushBarErrorMessage(value["msg"], context);
      }
    }).onError((error, stackTrace) {
      setChangeLoading(false);
      if (kDebugMode) {
        print('error: $error');
      }
    });
  }
}
