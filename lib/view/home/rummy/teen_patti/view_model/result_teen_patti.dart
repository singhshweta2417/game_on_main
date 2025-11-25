
import 'package:flutter/foundation.dart';
import 'package:game_on/res/view_model/user_view_model.dart';
import 'package:game_on/view/home/rummy/teen_patti/repo/teen_patti_repo.dart';
import 'package:game_on/utils/utils.dart';

class ResultTeenPattiViewModel with ChangeNotifier {
  final _teenPattiRepo = TeenPattiRepository();

  bool _loading = false;
  bool get loading => _loading;
  setLoading(bool value) {
    _loading = value;
    notifyListeners();
  }

  UserViewModel userProvider = UserViewModel();

  Future<void> teenPattiApi(
      dynamic winnerId, dynamic gameData, dynamic roomId, context) async {
    setLoading(true);
    Map data = {
      "winner_id": winnerId,
      "game_details": gameData,
      "room_id": roomId
    };
    _teenPattiRepo.teenPattiResultApi(data).then((value) {
      if (value['success'] == true) {
        setLoading(false);
        // Navigator.pop(context);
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
