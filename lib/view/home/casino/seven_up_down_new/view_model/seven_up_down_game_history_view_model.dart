import 'package:flutter/foundation.dart';
import 'package:game_on/model/user_model.dart';
import 'package:game_on/res/view_model/user_view_model.dart';
import 'package:game_on/view/home/casino/seven_up_down_new/7_up_model/jackpot_game_history_model.dart';
import 'package:game_on/view/home/casino/seven_up_down_new/seven_up_down_repo/seven_up_game_history_repo.dart';

class SevenUpDownGameHistoryViewModel with ChangeNotifier {
  final _sevenUpDownGameHistory = SevenUpGameHistoryRepository();

  bool _loader = false;
  bool get loader => _loader;
  setLoader(bool value) {
    _loader = value;
    notifyListeners();
  }

  SevenUpGameHistoryModel? _sevenUpDownGameHistoryModel;
  SevenUpGameHistoryModel? get sevenUpDownGameHistoryModel => _sevenUpDownGameHistoryModel;
  setSevenUpDownGameHistoryApi(SevenUpGameHistoryModel value) {
    _sevenUpDownGameHistoryModel = value;
    notifyListeners();
  }

  Future<void> sevenUpDownGameHistoryApi(context) async {
    setLoader(true);
    UserViewModel userViewModal = UserViewModel();
    UserModel user = await userViewModal.getUser();
    String userId = user.id.toString();
    _sevenUpDownGameHistory.sevenUpGameHistoryApi(context, userId,15).then((value) {
      if (value.status == 200) {
        setLoader(false);
        setSevenUpDownGameHistoryApi(value);
      } else {
        setLoader(false);
      }
    }).onError((error, stackTrace) {
      setLoader(false);
      if (kDebugMode) {
        print('error: $error');
      }
    });
  }
}
