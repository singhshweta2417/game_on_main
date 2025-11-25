import 'package:flutter/material.dart';
import 'package:game_on/generated/assets.dart';
import 'package:game_on/view/home/rummy/call_break/view/winner_screen.dart';
import 'package:provider/provider.dart' show Provider;

import '../../../../../utils/utils.dart';
import '../firebase_service/game_services.dart';
import '../res/app_color.dart';
import '../res/app_constant.dart' show AppConstant;
import '../res/const_text.dart' show ConstText, titleBold;
import '../view_model/services/game_service_view_model.dart';
import 'call_break_screen.dart';
import 'controller/card_controller.dart';

class WettingScreen extends StatefulWidget {
  const WettingScreen({super.key});

  @override
  State<WettingScreen> createState() => _WettingScreenState();
}

class _WettingScreenState extends State<WettingScreen> {
  @override
  Widget build(BuildContext context) {
    final gameCon = Provider.of<GameServiceViewModel>(context);
    final cardCon = Provider.of<CardController>(context);
    final gameStatus = gameCon.activeGame?[GameServices.gameStatus] ?? 0;
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        showDialog(
          context: context,
          barrierColor: Colors.transparent,
          builder: (BuildContext context) {
            return  Utils.showExitConfirmation(context);
          },
        );
      },
      child:  AnimatedSwitcher(
          duration: const Duration(milliseconds: 500),
          transitionBuilder: (child, animation) => FadeTransition(
            opacity: animation,
            child: child,
          ),
          child: getScreenFromStatus(gameStatus, gameCon, cardCon),

    ),

    );
  }
  Widget getScreenFromStatus(int gameStatus, GameServiceViewModel gameCon, CardController cardCon) {
    if (gameStatus < 2 || gameCon.activeGame == null) {
      return _buildWaitingUI(cardCon);
    } else if (gameStatus >= 2 && gameStatus <= 4) {
      return const CallBreakScreen();
    } else if (gameStatus == 5 ||gameStatus == 6 ) {
      return  WinnerScreen();
    } else {
      return const SizedBox();
    }
  }
  Widget _buildWaitingUI(CardController cardCon) {
    return Scaffold(
      backgroundColor: AppColor.scoreBgColor,
      body: Column(
        key: const ValueKey("WaitingUI"),
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(cardCon.noOfPlayerJoin - 1, (index) {
              return Stack(
                alignment: Alignment.center,
                children: [
                  const SizedBox(
                    width: 80,
                    height: 80,
                    child: CircularProgressIndicator(
                      strokeWidth: 4,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  ),
                  const CircleAvatar(
                    radius: 35,
                    backgroundImage: AssetImage(Assets.imagePerson6),
                  ),
                  ConstText(text: "Person${index + 1}"),
                ],
              );
            }),
          ),
          AppConstant.spaceHeight30,
          titleBold(text: "₹ 6.80", color: AppColor.white),
          AppConstant.spaceHeight30,
          const CircleAvatar(
            radius: 35,
            backgroundImage: AssetImage(Assets.imagePerson6),
          ),
          AppConstant.spaceHeight5,
           ConstText(text: "AXdj...."),
        ],
      ),
    );
  }
}
