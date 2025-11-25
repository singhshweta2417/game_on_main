import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:game_on/model/user_model.dart';
import 'package:game_on/res/view_model/user_view_model.dart';
import 'package:game_on/utils/utils.dart';
import 'package:game_on/view/home/casino/fun_target/controller/fun_target_controller.dart';
import 'package:game_on/view/home/casino/fun_target/repo/add_bet_repo.dart';
import 'package:provider/provider.dart';

class AddBetViewModel with ChangeNotifier {
  final _addBetRepo = AddBetRepository();

  bool _loading = false;
  bool get loading => _loading;

  setLoading(bool value) {
    _loading = value;
    notifyListeners();
  }

  Future<void> addBetApi(dynamic betData, context) async {
    final funTargetController =
        Provider.of<FunTargetController>(context, listen: false);
    setLoading(true);
    UserViewModel userViewModel = UserViewModel();
    UserModel user = await userViewModel.getUser();
    String userId = user.id.toString();
    Map data = {'user_id': userId, 'bets': betData};

    _addBetRepo.addBetApi(data).then((value) {
      if (value['status'] == 200) {
        setLoading(false);
        funTargetController.isBetAccepted(true);
        funTargetController.reBets = List.from(betData);
        Utils.flushBarSuccessMessage(
            value['message'].toString(), context);
        playTTSMessage("Bet Accepted Successfully");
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
}
