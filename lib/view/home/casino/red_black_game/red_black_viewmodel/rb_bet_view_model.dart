import 'package:flutter/foundation.dart';
import 'package:game_on/model/user_model.dart';
import 'package:game_on/res/view_model/profile_view_model.dart';
import 'package:game_on/res/view_model/user_view_model.dart';
import 'package:game_on/view/home/casino/seven_up_down_new/seven_up_down_repo/seven_up_bet_repo.dart';
import 'package:provider/provider.dart';

import '../../../../../utils/utils.dart';

class RedBlackBetViewModel with ChangeNotifier {
  final _redBlackBetRepo = SevenUpBetRepository();

  bool _loading = false;
  bool get loading => _loading;
  setLoading(bool value) {
    _loading = value;
    notifyListeners();
  }

  Future<void> redBlackBet(
    context,
    String heart,
    String club,
    String spade,
    String diamond,
    String red,
    String black,
    String joker,
  ) async {
    setLoading(true);
    UserViewModel userViewModal = UserViewModel();
    UserModel user = await userViewModal.getUser();
    String userId = user.id.toString();

    final betList = [
      {'number': '1', 'amount': heart},
      {'number': '2', 'amount': club},
      {'number': '3', 'amount': spade},
      {'number': '4', 'amount': diamond},
      {'number': '5', 'amount': red},
      {'number': '6', 'amount': black},
      {'number': '7', 'amount': joker},
    ];

    try {
      for (var bet in betList) {
        if (bet['amount'] != null && bet['amount'] != '0') {
          final response = await _redBlackBetRepo.sevenUpBet(
            userId,
            16,
            bet['number']!,
            bet['amount']!,
          );

          if (response['status'] != 200) {
            setLoading(false);
            Utils.flushBarErrorMessage(response['message'], context);
            return;
          }
        }
      }

      setLoading(false);
      Provider.of<ProfileViewModel>(context, listen: false).profileApi(context);
      Utils.flushBarSuccessMessage("Bet placed successfully!", context);
    } catch (e) {
      setLoading(false);
      if (kDebugMode) {
        print('error: $e');
      }
    }
  }
}
