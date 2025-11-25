
import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:game_on/utils/utils.dart';
import 'package:game_on/view/home/casino/fun_target/controller/fun_target_controller.dart';
import 'package:game_on/view/home/casino/fun_target/repo/fun_last_result_repo.dart';
import 'package:game_on/view/home/casino/fun_target/view_model/f_t_win_a_view_model.dart';
import 'package:provider/provider.dart';

import '../model/fun_last_result_model.dart';

class FunLastResultViewModel with ChangeNotifier {
  final _funLastResultRepo = FunLastResultRepository();

  List<Data> _funLastResultList = [];
  List<Data> get funLastResultList => _funLastResultList;

  setResultData(List<Data> value) {
    _funLastResultList = value;
    notifyListeners();
  }

  Future<void> funLastResultApi(bool isWin,context) async {
    final fTWinAViewModel =Provider.of<FTWinAViewModel>(context,listen: false);
    final funTargetController =Provider.of<FunTargetController>(context,listen: false);
    _funLastResultRepo.funLastResultApi().then((value) {
      if (value.status == 200) {
        // stop wheel
        funTargetController.notifyStop(value.data!.first.index!);
        Future.delayed(const Duration(seconds: 5),(){
          funTargetController.setCenterGif(false);
          playTTSMessage("Win Number is ${value.data!.first.number}");
          setResultData(value.data!);
          if(isWin){
            fTWinAViewModel.fTWinAApi(context);
          }
        });

      } else {
        Utils.flushBarErrorMessage(value.message.toString(), context);
      }
    }).onError((error, stackTrace) {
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
