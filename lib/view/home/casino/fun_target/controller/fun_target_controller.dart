import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:game_on/generated/assets.dart';
import 'package:game_on/res/view_model/profile_view_model.dart';
import 'package:game_on/view/home/casino/fun_target/res/fun_target_api_urls.dart';
import 'package:game_on/view/home/casino/fun_target/view_model/add_bet_view_model.dart';
import 'package:game_on/view/home/casino/fun_target/view_model/fun_last_result_view_model.dart';
import 'package:game_on/view/home/mini/titli_kabootar/res/sound.dart';
import 'package:provider/provider.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class FunTargetController with ChangeNotifier {
  late void Function() funStartWheel;
  late void Function(int index) funStopWheel;

  Future<void> playTTSMessage(String message) async {
    // Initialize FlutterTTS
    FlutterTts flutterTts = FlutterTts();

    // Set TTS options
    await flutterTts.setLanguage("en-US");
    await flutterTts.setSpeechRate(0.5);

    // Speak the message
    var result = await flutterTts.speak(message);

    if (result == 1) {
      if (kDebugMode) {
        print("TTS playback started.");
      }
    } else {
      if (kDebugMode) {
        print("Error playing TTS.");
      }
    }
  }


  void notifyStart() {
    funStartWheel();
    Audio.playSpinMusic(Assets.musicMoveChakra);
    notifyListeners();
  }

  void notifyStop(int index) {
    funStopWheel(index);
    notifyListeners();
  }

  // selected chip value
  int selectChipValue = 0;
  // total bet amount
  int totalAppliedBet = 0;
  // bet list
  List<Map<dynamic, int>> bets = [];
  // reBet list
  List<Map<dynamic, int>> reBets = [];
  // wheel center gif
  bool _wheelCenterGif = false;
  bool get wheelCenterGif => _wheelCenterGif;
  void setCenterGif(bool val) {
    _wheelCenterGif = val;
    notifyListeners();
  }

  bool _isTimerBlink = false;
  bool get isTimerBlink => _isTimerBlink;
  void isTimerBlinked(bool val) {
    _isTimerBlink = val;
    notifyListeners();
  }


  // bet accepted in particular period
  bool _isBetAccept = false;
  bool get isBetAccept => _isBetAccept;
  void isBetAccepted(bool val) {
    _isBetAccept = val;
    notifyListeners();
  }

  // add bet
  void activeFunBet(int gameId, int amount, context) {
    final profileViewModel = Provider.of<ProfileViewModel>(context, listen: false);
    Audio.playSpinMusic(Assets.musicPlaceChip);
    if (selectChipValue != 0) {
      if (amount > profileViewModel.balance) {
        if (kDebugMode) {
          print("Not enough wallet balance!");
        }
        return;
      }
      bool betExists = false;
      for (var bet in bets) {
        if (bet['game_id'] == gameId) {
          int newAmount = (bet['amount'] ?? 0) + amount;
          bet['amount'] = newAmount;
          betExists = true;
          break;
        }
      }

      if (!betExists) {
        bets.add({'game_id': gameId, 'amount': amount});
      }
      totalAppliedBet += selectChipValue;
      profileViewModel.deductBalance(selectChipValue);
    } else {
      if (kDebugMode) {
        print('Please select chips');
      }
    }
    notifyListeners();
  }

  // clear all bets
  void clearAll(context) {
    final profileViewModel =
    Provider.of<ProfileViewModel>(context, listen: false);
    profileViewModel
        .addBalance(bets.fold(0, (sum, element) => sum + element["amount"]!));
    bets.clear();
    totalAppliedBet = 0;
    notifyListeners();
  }

  // repeat bet
  void repeatBet(context){
    final profileViewModel = Provider.of<ProfileViewModel>(context, listen: false);
    final newAmount=reBets.fold(0, (sum, element) => sum + element["amount"]!);
    if( profileViewModel.balance >= newAmount){
      isBetAccepted(true);
      for (var bet in reBets) {
        bets.add({'game_id': bet['game_id']!, 'amount': bet['amount']!});
      }
      profileViewModel.deductBalance(newAmount);
      notifyListeners();
    }else{
      if (kDebugMode) {
        print("Not enough wallet balance!");
      }
    }
  }


  List<CoinModel> coinList = [
    CoinModel(value: 1, image: Assets.funTarget1),
    CoinModel(value: 5, image: Assets.funTarget5),
    CoinModel(value: 10, image: Assets.funTarget10),
    CoinModel(value: 50, image: Assets.funTarget50),
    CoinModel(value: 100, image: Assets.funTarget100),
    CoinModel(value: 500, image: Assets.funTarget500),
    CoinModel(value: 1000, image: Assets.funTarget1000),
    CoinModel(value: 5000, image: Assets.funTarget5000),
  ];

  List<int> funBetIdList = [1, 2, 3, 4, 5, 6, 7, 8, 9, 0];

  // timer api
  int _betTimer = 0;
  int _timerStatus = 0;

  int get betTimer => _betTimer;
  int get timerStatus => _timerStatus;

  void setData(int betTime, int status) {
    _betTimer = betTime;
    _timerStatus = status;
    notifyListeners();
  }

  AddBetViewModel addBetViewModel =AddBetViewModel();
  late IO.Socket _socket;
  void connectToServer(context) async {
    _socket = IO.io(
      FunTargetApiUrls.funSocketUrl,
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
    _socket.on(FunTargetApiUrls.funSocketEvent, (timerData) {
      final receiveData = jsonDecode(timerData);
      setData(receiveData['timerBetTime'], receiveData['timerStatus']);
      if(receiveData['timerBetTime']==5&&receiveData['timerStatus']==1){
        // set time blink and bet place api
        isTimerBlinked(true);
        if (bets.isNotEmpty && !isBetAccept) {
          addBetViewModel.addBetApi(bets, context);
        } else {
          if (kDebugMode) {
            print('bet not added!');
          }
        }
      }
      if(receiveData['timerBetTime']==10&&receiveData['timerStatus']==2){
        setCenterGif(true);
        isTimerBlinked(false);
        notifyStart();
      }
      if(receiveData['timerBetTime']==8&&receiveData['timerStatus']==2){
        final lastResultApi=Provider.of<FunLastResultViewModel>(context,listen: false);
        lastResultApi.funLastResultApi(true,context);
      }
      if(receiveData['timerBetTime']==1&&receiveData['timerStatus']==2){
        bets.clear();
        totalAppliedBet = 0;
        notifyListeners();
        isBetAccepted(false);
      }
    });
    _socket.connect();
  }

  void disConnectToServer(context) async {
    _socket.disconnect();
    Audio.audioPlayers.stop();
  }
}

class CoinModel {
  final String image;
  final int value;
  CoinModel({required this.image, required this.value});
}
