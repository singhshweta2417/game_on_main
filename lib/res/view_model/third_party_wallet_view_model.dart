import 'package:flutter/foundation.dart';
import 'package:game_on/model/block_chain/third_party_wallet_model.dart';
import 'package:game_on/model/user_model.dart';
import 'package:game_on/res/repo/third_party_wallet_repo.dart';
import 'package:game_on/res/view_model/user_view_model.dart';

class ThirdPartyWalletViewModel with ChangeNotifier {
  final _thirdPartyWalletRepo = ThirdPartyWalletRepository();

  bool _loading = false;

  bool get loading => _loading;

  setLoading(bool value) {
    _loading = value;
    notifyListeners();
  }

  ThirdPartyWalletModel? _thirdPartyModel;

  ThirdPartyWalletModel? get thirdPartyModel => _thirdPartyModel;

  setThirdPartyModelData(ThirdPartyWalletModel value) {
    _thirdPartyModel = value;
    notifyListeners();
  }

  Future<void> thirdPartyWalletApi(context) async {
    UserViewModel userProvider = UserViewModel();
    UserModel user = await userProvider.getUser();
    String userId = user.id.toString();
    _thirdPartyWalletRepo.thirdPartyWalletApi(userId).then((value) {
      if (value.status == 200) {
        setThirdPartyModelData(value);
      } else {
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
