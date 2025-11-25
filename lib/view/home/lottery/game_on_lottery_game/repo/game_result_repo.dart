import 'package:flutter/foundation.dart';
import 'package:game_on/helper/network/base_api_services.dart';
import 'package:game_on/helper/network/network_api_services.dart';
import 'package:game_on/view/home/lottery/game_on_lottery_game/model/game_on_result_model.dart';
import 'package:game_on/view/home/lottery/game_on_lottery_game/res/game_on_api.dart';

class GameOnResultRepository {
  final BaseApiServices _apiServices = NetworkApiServices();

  Future<GameOnResult> gameOnResultApi(dynamic data) async {
    try {
      dynamic response =
          await _apiServices.getPostApiResponse(GameOnApi.lotteryResult, data);
      return GameOnResult.fromJson(response);
    } catch (e) {
      if (kDebugMode) {
        print('Error occurred during gameOnResultApi: $e');
      }
      rethrow;
    }
  }
}
