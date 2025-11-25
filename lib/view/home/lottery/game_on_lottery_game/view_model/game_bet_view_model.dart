import 'package:flutter/foundation.dart';
import 'package:game_on/model/user_model.dart';
import 'package:game_on/res/view_model/user_view_model.dart';
import 'package:game_on/view/home/lottery/game_on_lottery_game/repo/game_lottery_bet_repo.dart';
import 'package:game_on/utils/utils.dart';

class GameBetViewModel with ChangeNotifier {
  final _gameOnBetRepo = GameOnBetRepository();

  bool _loading = false;

  bool get loading => _loading;

  setLoading(bool value) {
    _loading = value;
    notifyListeners();
  }

  Future<void> gameOnBetApi(
      dynamic selectedNumber, dynamic amount, context) async {
    setLoading(true);
    UserViewModel userProvider = UserViewModel();
    UserModel user = await userProvider.getUser();
    String userId = user.id.toString();
    Map data = {
      "userid": userId,
      "game_id": "19",
      "selected_numbers": selectedNumber,
      "amount": amount
    };
    _gameOnBetRepo.gameOnBetApi(data).then((value) {
      if (value['success'] == true) {
        setLoading(false);
        Utils.flushBarSuccessMessage(
            value['message'].toString(), context);
      } else {
        setLoading(false);
        Utils.flushBarErrorMessage(
            value['message'].toString(), context);
      }
    }).onError((error, stackTrace) {
      setLoading(false);
      if (kDebugMode) {
        print('error: $error');
      }
    });
  }
}
