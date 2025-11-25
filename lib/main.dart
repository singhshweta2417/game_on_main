import 'dart:io';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:game_on/material_imports.dart';
import 'package:game_on/model/color_prediction_result_provider.dart';
import 'package:game_on/offer/offer_view_model.dart';
import 'package:game_on/res/app_constant.dart';
import 'package:game_on/res/provider/bet_color_prediction_provider.dart';
import 'package:game_on/res/provider/bet_color_prediction_trx.dart';
import 'package:game_on/res/provider/gift_code_provider.dart';
import 'package:game_on/res/provider/plinko_bet_provider.dart';
import 'package:game_on/res/view_model/acc_view_model.dart';
import 'package:game_on/res/view_model/auth_view_model.dart';
import 'package:game_on/res/view_model/banner_view_model.dart';
import 'package:game_on/res/view_model/custom_service_view_model.dart';
import 'package:game_on/res/view_model/feedback_view_model.dart';
import 'package:game_on/res/view_model/notification_view_model.dart';
import 'package:game_on/res/view_model/profile_view_model.dart';
import 'package:game_on/res/view_model/service_center_view_model.dart';
import 'package:game_on/res/view_model/third_party_wallet_view_model.dart';
import 'package:game_on/res/view_model/transaction_view_model.dart';
import 'package:game_on/res/view_model/user_view_model.dart';
import 'package:game_on/utils/routes/routes.dart';
import 'package:game_on/utils/routes/routes_name.dart';
import 'package:game_on/view/home/casino/fun_target/controller/fun_target_controller.dart';
import 'package:game_on/view/home/casino/fun_target/view_model/add_bet_view_model.dart';
import 'package:game_on/view/home/casino/fun_target/view_model/f_t_win_a_view_model.dart';
import 'package:game_on/view/home/casino/fun_target/view_model/fun_last_result_view_model.dart';
import 'package:game_on/view/home/casino/fun_target/view_model/take_amount_view_model.dart';
import 'package:game_on/view/home/casino/lucky_card_12/controller/lucky_12_controller.dart';
import 'package:game_on/view/home/casino/lucky_card_12/view_model/lucky_12_bet_view_model.dart';
import 'package:game_on/view/home/casino/lucky_card_12/view_model/lucky_12_history_view_model.dart';
import 'package:game_on/view/home/casino/lucky_card_12/view_model/lucky_12_result_view_model.dart';
import 'package:game_on/view/home/casino/lucky_card_16/controller/lucky_16_controller.dart';
import 'package:game_on/view/home/casino/lucky_card_16/view_model/lucky_16_bet_view_model.dart';
import 'package:game_on/view/home/casino/lucky_card_16/view_model/lucky_16_history_view_model.dart';
import 'package:game_on/view/home/casino/lucky_card_16/view_model/lucky_16_result_view_model.dart';
import 'package:game_on/view/home/casino/red_black_game/red_black_viewmodel/rb_bet_view_model.dart';
import 'package:game_on/view/home/casino/red_black_game/red_black_viewmodel/rb_game_history_view_model.dart';
import 'package:game_on/view/home/casino/red_black_game/red_black_viewmodel/rb_result_view_model.dart';
import 'package:game_on/view/home/casino/red_black_game/red_black_viewmodel/rb_win_popup_view_model.dart';
import 'package:game_on/view/home/casino/red_black_game/red_black_viewmodel/red_black_socket_view_model.dart';
import 'package:game_on/view/home/casino/seven_up_down_new/view_model/seven_up_down_bet_view_model.dart';
import 'package:game_on/view/home/casino/seven_up_down_new/view_model/seven_up_down_game_history_view_model.dart';
import 'package:game_on/view/home/casino/seven_up_down_new/view_model/seven_up_down_result_view_model.dart';
import 'package:game_on/view/home/casino/seven_up_down_new/view_model/seven_up_down_win_popup.dart';
import 'package:game_on/view/home/casino/triple_chance/controller/triple_chance_controller.dart';
import 'package:game_on/view/home/casino/triple_chance/view_model/triple_chance_bet_view_model.dart';
import 'package:game_on/view/home/casino/triple_chance/view_model/triple_chance_history_view_model.dart';
import 'package:game_on/view/home/casino/triple_chance/view_model/triple_chance_result_view_model.dart';
import 'package:game_on/view/home/lottery/game_on_lottery_game/view_model/game_bet_view_model.dart';
import 'package:game_on/view/home/lottery/game_on_lottery_game/view_model/game_history_view_model.dart';
import 'package:game_on/view/home/lottery/game_on_lottery_game/view_model/game_on_result_view_model.dart';
import 'package:game_on/view/home/lottery/game_on_lottery_game/view_model/game_socket_controller.dart';
import 'package:game_on/view/home/lottery/trx/controller/trx_controller.dart';
import 'package:game_on/view/home/lottery/trx/view_model/trx_bet_view_model.dart';
import 'package:game_on/view/home/lottery/trx/view_model/trx_game_his_view_model.dart';
import 'package:game_on/view/home/lottery/trx/view_model/trx_my_bet_his_view_model.dart';
import 'package:game_on/view/home/lottery/trx/view_model/trx_result_view_model.dart';
import 'package:game_on/view/home/lottery/trx/view_model/trx_win_amount_view_model.dart';
import 'package:game_on/view/home/lottery/wingo/controller/win_go_controller.dart';
import 'package:game_on/view/home/lottery/wingo/view_model/win_go_bet_view_model.dart';
import 'package:game_on/view/home/lottery/wingo/view_model/win_go_game_his_view_model.dart';
import 'package:game_on/view/home/lottery/wingo/view_model/win_go_my_his_view_model.dart';
import 'package:game_on/view/home/lottery/wingo/view_model/win_go_pop_up_view_model.dart';
import 'package:game_on/view/home/lottery/wingo/view_model/win_go_result_view_model.dart';
import 'package:game_on/view/home/mini/kino_home_directory/api/kino_bet_api.dart';
import 'package:game_on/view/home/mini/kino_home_directory/api/kino_bet_history_api.dart';
import 'package:game_on/view/home/mini/kino_home_directory/api/kino_bool_provider.dart';
import 'package:game_on/view/home/mini/kino_home_directory/api/kino_result_api.dart';
import 'package:game_on/view/home/mini/mines/controller/mine_controller.dart';
import 'package:game_on/view/home/mini/mines/view_model/mine_bet_his_view_model.dart';
import 'package:game_on/view/home/mini/mines/view_model/mine_bet_view_model.dart';
import 'package:game_on/view/home/mini/mines/view_model/mine_cash_out_view_model.dart';
import 'package:game_on/view/home/mini/mines/view_model/mine_drop_down_view_model.dart';
import 'package:game_on/view/home/mini/titli_kabootar/controller/controller.dart';
import 'package:game_on/view/home/mini/titli_kabootar/controller/history_controller.dart';
import 'package:game_on/view/home/mini/titli_kabootar/view_model/bet_view_model.dart';
import 'package:game_on/view/home/mini/titli_kabootar/view_model/get_amount_view_model.dart';
import 'package:game_on/view/home/mini/titli_kabootar/view_model/history_view_model.dart';
import 'package:game_on/view/home/rummy/call_break/view/controller/card_controller.dart';
import 'package:game_on/view/home/rummy/call_break/view_model/services/game_service_view_model.dart';
import 'package:game_on/view/home/rummy/spin_to_win/controller/spin_controller.dart';
import 'package:game_on/view/home/rummy/spin_to_win/view_model/spin_bet_view_model.dart';
import 'package:game_on/view/home/rummy/spin_to_win/view_model/spin_history_view_model.dart';
import 'package:game_on/view/home/rummy/spin_to_win/view_model/spin_result_view_model.dart';
import 'package:game_on/view/home/rummy/teen_patti/view_model/result_teen_patti.dart';
import 'package:game_on/view/home/rummy/teen_patti/view_model/service/card_throw_animation.dart';
import 'package:game_on/view/home/rummy/teen_patti/view_model/service/game_services.dart';
import 'package:game_on/view/home/rummy/teen_patti/view_model/service/room_timer_service.dart';
import 'package:provider/provider.dart';
import 'package:url_strategy/url_strategy.dart';
import 'package:wakelock_plus/wakelock_plus.dart';
import 'firebase_options.dart';
import 'view/home/mini/titli_kabootar/view_model/result_view_model.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // GUCService.initialize();
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    debugPrint("error $e");
  }
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky,
      overlays: []);
  HttpOverrides.global = MyHttpOverrides();
  WidgetsFlutterBinding.ensureInitialized();
  setPathUrlStrategy();
  runApp(const MyApp());
}

double height = 0.0;
double screenHeight = 0.0;
double width = 0.0;
double screenWidth = 0.0;

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    Sizes.initSizing(context);
    double heightRatio = MediaQuery.of(context).size.height;
    double widthRatio = MediaQuery.of(context).size.width;
    height = heightRatio;
    width = widthRatio;
    height = MediaQuery.of(context).size.height;
    width = MediaQuery.of(context).size.width > 500
        ? 500
        : MediaQuery.of(context).size.width;
    screenHeight = MediaQuery.of(context).size.height;
    screenWidth = MediaQuery.of(context).size.width > 500
        ? 500
        : MediaQuery.of(context).size.width;

    WakelockPlus.enable();
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => UserViewModel()),
        ///Auth
        ChangeNotifierProvider(create: (context) => AuthViewModel()),
        ChangeNotifierProvider(create: (context) => GameServiceViewModel()),
        ChangeNotifierProvider(create: (context) => CardController()),
        ChangeNotifierProvider(create: (context) => ProfileViewModel()),
        ChangeNotifierProvider(create: (context) => ServiceCenterViewModel()),
        ChangeNotifierProvider(create: (context) => BannerViewModel()),
        ChangeNotifierProvider(create: (context) => AddAccViewModel()),
        ChangeNotifierProvider(create: (context) => GiftCardProvider()),
        ChangeNotifierProvider(create: (context) => ColorPredictionProvider()),
        ChangeNotifierProvider(create: (context) => BetColorResultProvider()),
        ChangeNotifierProvider(create: (context) => FeedbackViewModel()),
        ChangeNotifierProvider(create: (context) => TransactionViewModel()),
        ChangeNotifierProvider(create: (context) => NotificationViewModel()),
        ChangeNotifierProvider(create: (context) => CustomServiceViewModel()),
        ChangeNotifierProvider(
            create: (context) => BetColorResultProviderTRX()),
        ChangeNotifierProvider(create: (context) => PlinkoBetHistoryProvider()),
        //win go
        ChangeNotifierProvider(create: (context) => WinGoController()),
        ChangeNotifierProvider(create: (context) => WinGoGameHisViewModel()),
        ChangeNotifierProvider(create: (context) => WinGoMyHisViewModel()),
        ChangeNotifierProvider(create: (context) => WinGoPopUpViewModel()),
        ChangeNotifierProvider(create: (context) => WinGoBetViewModel()),
        ChangeNotifierProvider(create: (context) => WinGoResultViewModel()),
        ChangeNotifierProvider(create: (context) => OfferViewModel()),
        ChangeNotifierProvider(create: (context) => TrxBetViewModel()),
        ChangeNotifierProvider(create: (context) => TrxGameHisViewModel()),
        ChangeNotifierProvider(create: (context) => TrxMyBetHisViewModel()),
        ChangeNotifierProvider(create: (context) => TrxResultViewModel()),
        ChangeNotifierProvider(create: (context) => TrxController()),
        ChangeNotifierProvider(create: (context) => TrxWinAmountViewModel()),
        ChangeNotifierProvider(create: (context) => MineBetHisViewModel()),
        ChangeNotifierProvider(create: (context) => MineBetViewModel()),
        ChangeNotifierProvider(create: (context) => MineCashOutViewModel()),
        ChangeNotifierProvider(create: (context) => MineDropDownViewModel()),
        ChangeNotifierProvider(create: (context) => MineController()),
        ChangeNotifierProvider(create: (context) => KiNoBoolProvider()),
        ChangeNotifierProvider(create: (context) => KinoBetApi()),
        ChangeNotifierProvider(create: (context) => KinoGameHistoryApi()),
        ChangeNotifierProvider(create: (context) => KinoResultApi()),
        ChangeNotifierProvider(create: (context) => BetViewModel()),
        ChangeNotifierProvider(create: (context) => GetAmountViewModel()),
        ChangeNotifierProvider(create: (context) => HistoryViewModel()),
        ChangeNotifierProvider(create: (context) => ResultViewModel()),
        ChangeNotifierProvider(create: (context) => TitliController()),
        ChangeNotifierProvider(create: (context) => HistoryController()),

        ///lucky12
        ChangeNotifierProvider(create: (context) => Lucky12BetViewModel()),
        ChangeNotifierProvider(create: (context) => Lucky12HistoryViewModel()),
        ChangeNotifierProvider(create: (context) => Lucky12ResultViewModel()),
        ChangeNotifierProvider(create: (context) => Lucky12Controller()),

        ///lucky16
        ChangeNotifierProvider(create: (context) => Lucky16BetViewModel()),
        ChangeNotifierProvider(create: (context) => Lucky16HistoryViewModel()),
        ChangeNotifierProvider(create: (context) => Lucky16ResultViewModel()),
        ChangeNotifierProvider(create: (context) => Lucky16Controller()),

        ///tripleChance
        ChangeNotifierProvider(create: (context) => TripleChanceBetViewModel()),
        ChangeNotifierProvider(
            create: (context) => TripleChanceHistoryViewModel()),
        ChangeNotifierProvider(
            create: (context) => TripleChanceResultViewModel()),
        ChangeNotifierProvider(create: (context) => TripleChanceController()),

        ///spinToWin
        ChangeNotifierProvider(create: (context) => SpinBetViewModel()),
        ChangeNotifierProvider(create: (context) => SpinHistoryViewModel()),
        ChangeNotifierProvider(create: (context) => SpinResultViewModel()),
        ChangeNotifierProvider(create: (context) => SpinController()),

        ///funTarget
        ChangeNotifierProvider(create: (context) => AddBetViewModel()),
        ChangeNotifierProvider(create: (context) => FTWinAViewModel()),
        ChangeNotifierProvider(create: (context) => FunLastResultViewModel()),
        ChangeNotifierProvider(create: (context) => TakeAmountViewModal()),
        ChangeNotifierProvider(create: (context) => FunTargetController()),

        ///teenPatti
        ChangeNotifierProvider(create: (context) => TeenPattiGameController()),
        ChangeNotifierProvider(create: (context) => CardThrowAnimation()),
        ChangeNotifierProvider(create: (context) => RoomTimerProvider()),
        ChangeNotifierProvider(create: (context) => ResultTeenPattiViewModel()),

        ///RedBlack
        ChangeNotifierProvider(create: (context) => RedBlackBetViewModel()),
        ChangeNotifierProvider(
            create: (context) => RedBlackGameHistoryViewModel()),
        ChangeNotifierProvider(create: (context) => RedBlackPopUpViewModel()),
        ChangeNotifierProvider(create: (context) => RedBlackResultViewModel()),
        ChangeNotifierProvider(create: (context) => RedBlackSocketViewModel()),

        ///7UpDown
        ChangeNotifierProvider(create: (context) => SevenUpDownViewModel()),
        ChangeNotifierProvider(
            create: (context) => SevenUpDownGameHistoryViewModel()),
        ChangeNotifierProvider(
            create: (context) => SevenUpDownResultViewModel()),
        ChangeNotifierProvider(
            create: (context) => SevenUpDownPopUpViewModel()),
        ///GameOnBet
        ChangeNotifierProvider(create: (context) => GameBetViewModel()),
        ChangeNotifierProvider(create: (context) => GameOnController()),
        ChangeNotifierProvider(create: (context) => GameOnResultViewModel()),
        ChangeNotifierProvider(create: (context) => GameOnHistoryViewModel()),
        ///BlockChain
        ChangeNotifierProvider(create: (context) => ThirdPartyWalletViewModel()),
      ],
      child: Builder(
        builder: (context) {
          if (kIsWeb) {
            width = MediaQuery.of(context).size.width > 500
                ? 500
                : MediaQuery.of(context).size.width;
            return MaterialApp(
              navigatorKey: navigatorKey,
              builder: (context, child) {
                return Center(
                  child: Container(
                    constraints: BoxConstraints(
                      maxWidth: width,
                    ),
                    child: child,
                  ),
                );
              },
              title: AppConstants.appName,
              debugShowCheckedModeBanner: false,
              initialRoute: RoutesName.splashScreen,
              onGenerateRoute: (settings) {
                if (settings.name != null) {
                  return MaterialPageRoute(
                    builder: Routers.generateRoute(settings.name!),
                    settings: settings,
                  );
                }
                return null;
              },
            );
          } else {
            return MaterialApp(
              navigatorKey: navigatorKey,
              title: AppConstants.appName,
              debugShowCheckedModeBanner: false,
              // home: TimerPage(),
              initialRoute: RoutesName.splashScreen,
              onGenerateRoute: (settings) {
                if (settings.name != null) {
                  return MaterialPageRoute(
                    builder: Routers.generateRoute(settings.name!),
                    settings: settings,
                  );
                }
                return null;
              },
            );
          }
        },
      ),
    );
  }
}

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}

