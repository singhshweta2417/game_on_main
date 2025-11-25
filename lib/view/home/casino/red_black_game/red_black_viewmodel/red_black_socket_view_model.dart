import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_flip_card/controllers/flip_card_controllers.dart';
import 'package:game_on/generated/assets.dart';
import 'package:game_on/res/components/audio.dart';
import 'package:game_on/res/view_model/profile_view_model.dart';
import 'package:game_on/view/home/casino/red_black_game/red_black_viewmodel/rb_bet_view_model.dart';
import 'package:game_on/view/home/casino/red_black_game/red_black_viewmodel/rb_result_view_model.dart';
import 'package:game_on/view/home/casino/red_black_game/red_black_viewmodel/rb_win_popup_view_model.dart';
import 'package:game_on/view/home/casino/red_black_game/res/api_url.dart';
import 'package:game_on/view/home/mini/Aviator/widget/image_toast.dart';
import 'package:provider/provider.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class RedBlackSocketViewModel extends ChangeNotifier{

  int _timerBetTime = 0;

  int get timerBetTime => _timerBetTime;

  void setData(int betTime) {
    _timerBetTime = betTime;
    notifyListeners();
  }


  final cardFlip = FlipCardController();

  void _handleFlipCards(int newCountdownSeconds) {
    cardFlip.flipcard();

    _timerBetTime = newCountdownSeconds;
  }
  int selectedCart = 0;

  dynamic wallet = 0;
  int heartCount = 0;
  int spadeCount = 0;
  int diamondCount = 0;
  int clubCount = 0;
  int jokerCount = 0;
  int blackCount = 0;
  int redCount = 0;
  void countAndCoinClear() {
    heartCount = 0;
    spadeCount = 0;
    diamondCount = 0;
    clubCount = 0;
    jokerCount = 0;
    blackCount = 0;
    redCount = 0;
    selectedCart = 0;
  }

  bool isRunning = false;
  bool hideButton = false;
  bool firstCome = false;
  int secondsElapsed = 20;
  Timer? secondTimer;

  bool betBool = false;


  void startSecondTimer() {
    secondTimer = Timer.periodic(const Duration(seconds: 1), (Timer t) {
      if (secondsElapsed > 0) {
        secondsElapsed--;
      } else {
        secondTimer?.cancel();
      }
    });
  }
  //
  void resetSecondTimer() {
    secondTimer?.cancel();
    secondsElapsed = 20;
    isRunning = false;
  }

  late IO.Socket _socket;
  void connectToServer(context) async {
    Provider.of<RedBlackBetViewModel>(context, listen: false);
   final walletData= Provider.of<ProfileViewModel>(context, listen: false);

    _socket = IO.io(
      RedAndBlackApiUrl.socketUrl,
      IO.OptionBuilder().setTransports(['websocket']).build(),
    );
    _socket.on('connect', (_) {
      if (kDebugMode) {
        print('Connected');
      }
    });
    _socket.onConnectError((errorData) {
      if (kDebugMode) {
        print('Connection error: $errorData');
      }
    });
    _socket.on(RedAndBlackApiUrl.eventName, (timerData) async {
      final receiveData = jsonDecode(timerData);
      setData(receiveData['timerBetTime']);
      // bet on
      if (receiveData['timerBetTime'] == 29) {
        wallet = double.parse(walletData.balance.toString());
        _handleFlipCards(receiveData['timerBetTime']);
        if (firstCome == false) {
        } else {
          ImageToast.show(
              imagePath: Assets.dragonTigerStartBetting,
              heights: 100,
              context: context);
          isRunning = true;
          hideButton = false;
          startSecondTimer();
        }
      } else if (receiveData['timerBetTime'] == 15) {
        if (firstCome == false) {
        } else {
          ImageToast.show(
              imagePath: Assets.dragonTigerStopBetting,
              heights: 100,
              context: context);
          hideButton = true;
        }
      } else if (receiveData['timerBetTime'] == 10) {
        if (firstCome == false) {
        } else {
          if (redCount == 0 &&
              blackCount == 0 &&
              heartCount == 0 &&
              clubCount == 0 &&
              spadeCount == 0 &&
              diamondCount == 0 &&
              jokerCount == 0) {
          } else {
            final betProvider =
            Provider.of<RedBlackBetViewModel>(context, listen: false);
            betProvider.redBlackBet(
              context,
              heartCount.toString(),
              clubCount.toString(),
              spadeCount.toString(),
              diamondCount.toString(),
              redCount.toString(),
              blackCount.toString(),
              jokerCount.toString(),
            );
          }
        }
      } else if (receiveData['timerBetTime'] == 6) {
        if (firstCome == false) {
        } else {
          if (isRunning) {
            final resultProvider =
            Provider.of<RedBlackResultViewModel>(context, listen: false);
            resultProvider.rBResultApi(context, "10");
            resetSecondTimer();
            wallet = double.parse(
                context.read<ProfileViewModel>().balance.toString());
          }
        }
        _handleFlipCards(receiveData['timerBetTime']);
      } else if (receiveData['timerBetTime'] == 1) {
        final resultProvider =
        Provider.of<RedBlackResultViewModel>(context, listen: false);
        resultProvider.rBResultApi(context, "30");
        countAndCoinClear();
        final popupProvider =
        Provider.of<RedBlackPopUpViewModel>(context, listen: false);
        popupProvider.winAmountRb(context,
            "${resultProvider.sevenResultModel?.data!.first.gamesNo + 1}");
        firstCome = true;
      }
    });
    _socket.connect();
  }

  void disConnectToServer() async {
    try {
      if (_socket.connected) {
        _socket.disconnect();
        _socket.clearListeners();
        _socket.close();
      }
      Audio.audioPlayers.stop();
    } catch (e) {
      if (kDebugMode) print('Error disconnecting socket: $e');
    }
  }

}