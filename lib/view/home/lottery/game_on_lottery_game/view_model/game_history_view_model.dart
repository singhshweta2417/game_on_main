import 'package:flutter/foundation.dart';
import 'package:game_on/model/user_model.dart';
import 'package:game_on/res/view_model/user_view_model.dart';
import 'package:game_on/view/home/lottery/game_on_lottery_game/model/game_on_history_model.dart';
import 'package:game_on/view/home/lottery/game_on_lottery_game/repo/game_on_history_repo.dart';

class GameOnHistoryViewModel with ChangeNotifier {
  final _gameOnHistoryRepo = GameOnHistoryRepository();

  bool _loading = false;

  bool get loading => _loading;

  setLoading(bool value) {
    _loading = value;
    notifyListeners();
  }

  GameOnResultHistory? _gameOnHistoryModel;

  GameOnResultHistory? get gameOnHistoryModel => _gameOnHistoryModel;

  setListData(GameOnResultHistory value) {
    _gameOnHistoryModel = value;
    notifyListeners();
  }

  Future<void> gameOnHistoryApi(context) async {
    UserViewModel userProvider = UserViewModel();
    UserModel user = await userProvider.getUser();
    String userId = user.id.toString();
    Map data = {"user_id": userId};
    _gameOnHistoryRepo.gameOnHistoryApi(data).then((value) {
      if (value.success == true) {
        setListData(value);
      } else {
        if (kDebugMode) {
          print('value: ${value.message}');
        }
      }
    }).onError((error, stackTrace) {
      if (kDebugMode) {
        print('error: $error');
      }
    });
  }
}
