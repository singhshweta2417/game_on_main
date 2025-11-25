import 'package:flutter/foundation.dart';
import 'package:game_on/helper/network/base_api_services.dart';
import 'package:game_on/helper/network/network_api_services.dart';
import 'package:game_on/view/home/lottery/game_on_lottery_game/model/game_on_history_model.dart';
import 'package:game_on/view/home/lottery/game_on_lottery_game/res/game_on_api.dart';

class GameOnHistoryRepository {
  final BaseApiServices _apiServices = NetworkApiServices();

  Future<GameOnResultHistory> gameOnHistoryApi(dynamic data) async {
    try {
      dynamic response = await _apiServices.getPostApiResponse(
          GameOnApi.lotteryResultHistory, data);
      return GameOnResultHistory.fromJson(response);
    } catch (e) {
      if (kDebugMode) {
        print('Error occurred during gameOnHistoryApi: $e');
      }
      rethrow;
    }
  }
}
