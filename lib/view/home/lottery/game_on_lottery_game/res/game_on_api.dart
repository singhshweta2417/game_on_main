import 'package:game_on/res/api_urls.dart';

class GameOnApi {
  static const baseUrl = ApiUrl.configModel;
  static const gameOnBet = "${baseUrl}blockchain-bets";
  static const lotteryResult = "${baseUrl}lottery_result";
  static const lotteryResultHistory = "${baseUrl}lottery-result-history";
  // socket name
  static const timerGameOnUrl = "https://aviatorudaan.com/";
  static const timerGameOnEvent = "testlottery";
}
