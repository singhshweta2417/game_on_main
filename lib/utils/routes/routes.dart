import 'package:game_on/res/aap_colors.dart';
import 'package:game_on/utils/routes/routes_name.dart';
import 'package:game_on/view/account/gifts.dart';
import 'package:game_on/view/account/service_center/customer_service.dart';
import 'package:game_on/view/account/service_center/feedback.dart';
import 'package:game_on/view/auth/forget_password_otp.dart';
import 'package:game_on/view/auth/login_screen.dart';
import 'package:game_on/view/auth/register_otp.dart';
import 'package:game_on/view/auth/splash_screen.dart';
import 'package:game_on/view/bottom/bottom_nav_bar.dart';
import 'package:game_on/view/home/casino/fun_target/fun_target_port.dart';
import 'package:game_on/view/home/casino/lucky_card_12/lucky_card_12_portrait.dart';
import 'package:game_on/view/home/casino/lucky_card_16/lucky_card_16_portrait.dart';
import 'package:game_on/view/home/casino/triple_chance/triple_chance_portrait.dart';
import 'package:game_on/view/home/lottery/game_on_lottery_game/game_on_screen.dart';
import 'package:game_on/view/home/lottery/game_on_lottery_game/widgets/game_on_history.dart';
import 'package:game_on/view/home/lottery/wingo/win_go.dart';
import 'package:game_on/view/home/mini/Aviator/home_page_aviator.dart';
import 'package:game_on/view/home/mini/titli_kabootar/view/titli_home.dart';
import 'package:game_on/view/home/notification.dart';
import 'package:game_on/view/home/rummy/spin_to_win/spin_to_win_portrait.dart';
import 'package:game_on/view/home/rummy/teen_patti/user_interface/game_screens/game_ui_control_screen.dart';
import 'package:game_on/view/wallet/add_bank_account.dart';
import 'package:game_on/view/wallet/deposit_history.dart';
import 'package:game_on/view/wallet/deposit_screen.dart';
import 'package:game_on/view/wallet/withdraw_screen.dart';
import 'package:game_on/view/wallet/withdrawal_history.dart';
import 'package:flutter/material.dart';
import '../../res/components/text_widget.dart';

class Routers {
  static WidgetBuilder generateRoute(String routeName) {
    switch (routeName) {
      case RoutesName.splashScreen:
        return (context) => const SplashScreen();
      case RoutesName.bottomNavBar:
        return (context) => const BottomNavBar();
      case RoutesName.loginScreen:
        return (context) => const LoginScreen();
      case RoutesName.registerScreenOtp:
        return (context) => const RegisterScreenOtp();
      case RoutesName.forgetPasswordScreen:
        return (context) => const ForgetPasswordScreen();
      case RoutesName.depositScreen:
        return (context) => const DepositScreen();
      case RoutesName.withdrawScreen:
        return (context) => const WithdrawScreen();
      case RoutesName.addBankAccount:
        return (context) => const AddBankAccount();
      case RoutesName.depositHistory:
        return (context) => const DepositHistory();
      case RoutesName.withdrawalHistory:
        return (context) => const WithdrawHistory();
      case RoutesName.aviatorGame:
        return (context) => const GameAviator();
      case RoutesName.winGoScreen:
        return (context) => const WinGo();
      case RoutesName.feedbackScreen:
        return (context) => const FeedbackPage();
      case RoutesName.giftsScreen:
        return (context) => const GiftsPage();
      case RoutesName.waitingActivity:
        return (context) => const GameUIControlScreenActivity();
      case RoutesName.titli:
        return (context) => const TitliHomeScreen();
      case RoutesName.funTargetPortrait:
        return (context) => const FunTargetPortrait();
      case RoutesName.notificationScreen:
        return (context) => const NotificationScreen();
      case RoutesName.customerCareService:
        return (context) => const CustomerCareService();
      case RoutesName.gameOnScreen:
        return (context) => const GameOnScreen();
      case RoutesName.tripleChancePortrait:
        return (context) => const TripleChancePortrait();
      case RoutesName.luckyCard12Portrait:
        return (context) => const LuckyCard12Portrait();
      case RoutesName.luckyCard16Portrait:
        return (context) => const LuckyCard16Portrait();
      case RoutesName.spinToWinPortrait:
        return (context) => const SpinToWinPortrait();
      case RoutesName.gameOnHistory:
        return (context) => const GameOnHistory();
      default:
        return (context) => Scaffold(
              body: Center(
                child: textWidget(
                    text: 'No Route Found!',
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.whiteColor),
              ),
            );
    }
  }
}
