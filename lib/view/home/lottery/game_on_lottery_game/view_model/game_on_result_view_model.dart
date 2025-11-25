import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:game_on/generated/assets.dart';
import 'package:game_on/main.dart';
import 'package:game_on/model/user_model.dart';
import 'package:game_on/res/components/text_widget.dart';
import 'package:game_on/res/view_model/user_view_model.dart';
import 'package:game_on/view/home/lottery/game_on_lottery_game/model/game_on_result_model.dart';
import 'package:game_on/view/home/lottery/game_on_lottery_game/repo/game_result_repo.dart';
import '../../../../../utils/utils.dart';

class GameOnResultViewModel with ChangeNotifier {
  final _gameOnResultRepo = GameOnResultRepository();

  bool _loading = false;
  bool get loading => _loading;
  setLoading(bool value) {
    _loading = value;
    notifyListeners();
  }

  List<Data> _gameOnResultList = [];
  List<Data> get gameOnResultList => _gameOnResultList;
  setListData(List<Data> value) {
    _gameOnResultList = value;
    notifyListeners();
  }

  int _winAmount = 0;
  int get winAmount => _winAmount;
  setWinAmount(int value) {
    _winAmount = value;
    notifyListeners();
  }

  UserViewModel userProvider = UserViewModel();
  Future<void> gameOnApi(context) async {
    UserModel user = await userProvider.getUser();
    String userId = user.id.toString();
    setLoading(true);
    Map data = {"game_id": "19", "limit": "5", "user_id": userId};
    _gameOnResultRepo.gameOnResultApi(data).then((value) {
      if (value.status == 200) {
        setListData(value.data!);
        if (int.tryParse(value.winAmount.toString()) != 0) {
          _showWinPopup(value.data!.first.gamesNo, value.winAmount, value.lossAmount, context);
        }

        setLoading(false);
      } else {
        setLoading(false);
        Utils.flushBarSuccessMessage(
            value.message.toString(), context);
      }
    }).onError((error, stackTrace) {
      setLoading(false);
      if (kDebugMode) {
        print('error: $error');
      }
    });
  }

  void _showWinPopup(gameSno, winText, loss, context) {
    // Show the dialog and store the returned Future
    Future.delayed(Duration.zero, () {
      showDialog(
        context: context,
        builder: (context) {
          // Automatically dismiss after 2 seconds
          Future.delayed(const Duration(seconds: 2), () {
            Navigator.of(context).pop();
          });

          return Dialog(
            child: Container(
              height: height * 0.2,
              width: width * 0.6,
              color: Colors.deepOrangeAccent,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Image(
                    image: const AssetImage(Assets.imagesWinImage),
                    height: height * 0.08,
                  ),
                  textWidget(text: 'Congratulations You Win!',fontSize: 15,fontWeight: FontWeight.w700),
                  textWidget(text: 'Win Amount: $winText',fontSize: 15,fontWeight: FontWeight.w700),
                ],
              ),
            ),
          );
        },
      );
    });
  }
}
