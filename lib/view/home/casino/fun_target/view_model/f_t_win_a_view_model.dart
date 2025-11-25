
import 'package:flutter/foundation.dart';
import 'package:game_on/model/user_model.dart';
import 'package:game_on/res/view_model/user_view_model.dart';
import 'package:game_on/view/home/casino/fun_target/repo/f_t_win_a_repo.dart';

class FTWinAViewModel with ChangeNotifier {
  final _fTWinARepo=FTWinARepository();
  dynamic _winAmount=0;

  dynamic get winAmount => _winAmount;

  void setWinAmount(dynamic val) {
    _winAmount = val;
    notifyListeners();
  }

  int? _winNumber;

  int? get winNumber => _winNumber;

  void setWinNumber(int val) {
    _winNumber = val;
    notifyListeners();
  }

  int _winStatus=1;
  int get winStatus => _winStatus;

  void setWinStatus(int val) {
    _winStatus = val;
    notifyListeners();
  }

  bool _showRes = false;
  bool get showRes => _showRes;

  void setShowResult(bool val) {
    _showRes = val;
    notifyListeners();
  }

  Future<void> fTWinAApi(context) async {
    UserViewModel userViewModel=UserViewModel();
    UserModel user = await userViewModel.getUser();
    String userId = user.id.toString();
    _fTWinARepo.fTWinAApi(userId).then((value) {
      if (value['status'] == 200) {
        setWinAmount(value['win_amount']);
        setWinNumber(value['win_number']);
        setWinStatus(value['game_status']);
        if(value['win_amount'] !=0){
          setShowResult(true);
        }
        Future.delayed(const Duration(seconds: 5),(){
          setShowResult(false);
        });
      } else {
        if (kDebugMode) {
          print('value: ${value['message']}');
        }
      }
    }).onError((error, stackTrace) {
      if (kDebugMode) {
        print('error: $error');
      }
    });
  }

}