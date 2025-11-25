import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:game_on/model/user_model.dart';
import 'package:game_on/res/view_model/profile_view_model.dart';
import 'package:game_on/res/view_model/user_view_model.dart';
import 'package:game_on/view/home/casino/seven_up_down_new/7_up_model/jackpot_win_popup_model.dart';
import 'package:game_on/view/home/casino/seven_up_down_new/seven_up_down_repo/seven_up_win_popup_repo.dart';
import 'package:game_on/view/home/lottery/wingo/widgets/loss_pop_up.dart';
import 'package:provider/provider.dart';

import '../../../lottery/wingo/widgets/win_pop_up.dart';

class SevenUpDownPopUpViewModel with ChangeNotifier {
  final _sevenPopUpRepo = SevenUpPopUpRepository();

  bool _loadingGameWin = false;
  bool get loadingGameWin => _loadingGameWin;
  setLoadingGameWin(bool value) {
    _loadingGameWin = value;
    notifyListeners();
  }

  SevenUpWinPopupModel? _sevenWinPopupModel;
  SevenUpWinPopupModel? get sevenWinPopupModel => _sevenWinPopupModel;
  setWinAmountData(SevenUpWinPopupModel value, context) {
    _sevenWinPopupModel = value;
    notifyListeners();
  }

  Future<void> winAmountSeven(context, dynamic period) async {
    setLoadingGameWin(true);
    UserViewModel userViewModal = UserViewModel();
    UserModel user = await userViewModal.getUser();
    String userId = user.id.toString();
    _sevenPopUpRepo.winAmountSevenUpApi(userId, period, 15).then((value) {
      if (value.status == 200) {
        setLoadingGameWin(false);
        setWinAmountData(value, context);
        if (value.win != 0) {
          showDialog(
            context: context,
            builder: (BuildContext context) {
              return WinPopUpPage(
                winNumber: value.number!,
                winAmount: value.win.toString(),
                gameSrNo: value.gamesNo!,
                gameId: value.gameid!,
                result: value.result.toString(),
              );
            },
          );
          Provider.of<ProfileViewModel>(context, listen: false)
              .profileApi(context);
        } else {
          showDialog(
            context: context,
            builder: (BuildContext context) {
              return LossPopUpPage(
                winNumber: value.number!,
                winAmount: value.win.toString(),
                gameSrNo: value.gamesNo!,
                gameId: value.gameid!,
                result: value.result.toString(),
              );
            },
          );
          Provider.of<ProfileViewModel>(context, listen: false)
              .profileApi(context);
        }
      } else {
        if (kDebugMode) {
          print('Bet not place in this period no!');
        }
      }
    }).onError((error, stackTrace) {
      setLoadingGameWin(false);
      if (kDebugMode) {
        print('Error: $error');
      }
    });
  }
}
