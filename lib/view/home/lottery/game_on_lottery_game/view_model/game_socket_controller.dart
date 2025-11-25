import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:game_on/view/home/lottery/game_on_lottery_game/res/game_on_api.dart';
import 'package:game_on/view/home/lottery/game_on_lottery_game/view_model/game_bet_view_model.dart';
import 'package:game_on/view/home/lottery/game_on_lottery_game/view_model/game_on_result_view_model.dart';
import 'package:game_on/view/home/mini/titli_kabootar/res/sound.dart';
import 'package:game_on/view/home/mini/titli_kabootar/view_model/bet_view_model.dart';
import 'package:provider/provider.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class GameOnController with ChangeNotifier {
  int totalBetAmount = 0;
  int _timerBetTime = 0;

  int get timerBetTime => _timerBetTime;

  void setData(int betTime) {
    _timerBetTime = betTime;
    notifyListeners();
  }

  List<Map<dynamic, int>> reBets = [];

  bool _isBetAccept = false;
  bool get isBetAccept => _isBetAccept;
  void isBetAccepted(bool val) {
    _isBetAccept = val;
    notifyListeners();
  }

  bool _resultShowTime = false;
  bool get resultShowTime => _resultShowTime;
  void setResultShowTime(bool val) {
    _resultShowTime = val;
    notifyListeners();
  }

  bool _showBettingTime = false;
  bool get showBettingTime => _showBettingTime;
  void setBettingTime(bool val) {
    _showBettingTime = val;
    notifyListeners();
  }

  bool betBool = false;
  late IO.Socket _socket;
  void connectToServer(selectedNumber, amount, context) async {
    final resultProvider =
        Provider.of<GameBetViewModel>(context, listen: false);
    final game = Provider.of<GameOnResultViewModel>(context, listen: false);
    _socket = IO.io(
      GameOnApi.timerGameOnUrl,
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
    _socket.on(GameOnApi.timerGameOnEvent, (timerData) async {
      final receiveData = jsonDecode(timerData);
      setData(receiveData['timerBetTime']);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (receiveData['timerBetTime'] == 10) {
          playTTSMessage('NO MORE PLAY');
          setBettingTime(false);
          resultProvider.gameOnBetApi(selectedNumber, amount, context);
        }
        if (receiveData['timerBetTime'] == 29) {
          game.gameOnApi(context);
          notifyListeners();
          isBetAccepted(false);
        }
      });
    });
    _socket.connect();
  }

  void disConnectToServer(context) async {
    _socket.disconnect();
    _socket.clearListeners();
    _socket.close();
    Audio.audioPlayers.stop();
    if (kDebugMode) {
      print('SOCKET DISCONNECT');
    }
  }
}
