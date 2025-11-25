import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:game_on/helper/response/api_response.dart';
import 'package:game_on/model/add_account_view_model.dart';
import 'package:game_on/model/user_model.dart';
import 'package:game_on/res/repo/account_repo.dart';
import 'package:game_on/res/view_model/user_view_model.dart';
import 'package:game_on/utils/routes/routes_name.dart';

import '../../utils/utils.dart';

class AddAccViewModel with ChangeNotifier {
  final _addAccRepo = AccountRepository();

  ///AddAccount
  bool _addAccLoading = false;

  bool get loading => _addAccLoading;

  setAddAccLoading(bool value) {
    _addAccLoading = value;
    notifyListeners();
  }

  UserViewModel userProvider = UserViewModel();
  Future<void> addAccountApi(dynamic name, dynamic bankName, dynamic accountNo,
      dynamic branch, dynamic ifsc, dynamic upiId, context) async
  {
    setAddAccLoading(true);
    UserModel user = await userProvider.getUser();
    String token = user.id.toString();
    Map data = {
      "user_id": token,
      "name": name,
      "account_number": accountNo,
      "ifsc_code": ifsc,
      "bank_name": bankName,
      "branch": branch,
      "upi_id": upiId
    };
    _addAccRepo.addAccountApi(data).then((value) {
      setAddAccLoading(false);
      if (value["status"] == 200) {
        Navigator.pushReplacementNamed(context, RoutesName.withdrawScreen);
        Utils.flushBarSuccessMessage(value['message'], context);
        setAddAccLoading(false);
      } else {
        if (kDebugMode) {
          print('value');
        }
        setAddAccLoading(false);
        Utils.flushBarErrorMessage(value['message'], context);
      }
    }).onError((error, stackTrace) {
      setAddAccLoading(false);
      if (kDebugMode) {
        print('error: $error');
      }
    });
  }

  ///ViewAccount

  ApiResponse<AccountModel> _accountModel = ApiResponse.loading();

  ApiResponse<AccountModel> get accountModel =>
      _accountModel;

  void setAccountModel(ApiResponse<AccountModel> response) {
    if (_accountModel != response) {
      _accountModel = response;
      notifyListeners();
    }
  }


  Future<void> accountViewApi(context) async {
    UserViewModel userProvider = UserViewModel();
    UserModel user = await userProvider.getUser();
    String userId = user.id.toString();
    _addAccRepo.accountViewApi(userId).then((value) {
      if (value.status == 200) {
        setAccountModel(ApiResponse.completed(value));
      } else {
        setAccountModel(ApiResponse.completed(value));
        if (kDebugMode) {
          print('value');
        }
      }
    }).onError((error, stackTrace) {
      if (kDebugMode) {
        print('error: $error');
      }
    });
  }

}
