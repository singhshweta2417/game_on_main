
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:game_on/generated/assets.dart';
import 'package:game_on/main.dart';
import 'package:game_on/res/orientation.dart';
import 'package:game_on/res/view_model/profile_view_model.dart';
import 'package:game_on/view/bottom/bottom_nav_bar.dart';
import 'package:game_on/view/home/casino/fun_target/controller/fun_target_controller.dart';
import 'package:game_on/view/home/casino/fun_target/res/custom_container.dart';
import 'package:game_on/view/home/casino/fun_target/res/fun_target_color.dart';
import 'package:game_on/view/home/casino/fun_target/res/text_style/small_text.dart';
import 'package:game_on/view/home/casino/fun_target/res/text_style/title_style.dart';
import 'package:game_on/view/home/casino/fun_target/view_model/add_bet_view_model.dart';
import 'package:game_on/view/home/casino/fun_target/view_model/f_t_win_a_view_model.dart';
import 'package:game_on/view/home/casino/fun_target/view_model/fun_last_result_view_model.dart';
import 'package:game_on/view/home/casino/fun_target/view_model/take_amount_view_model.dart';
import 'package:game_on/view/home/casino/fun_target/widget/blinking.dart';
import 'package:game_on/view/home/casino/fun_target/widget/fun_decoration.dart';
import 'package:game_on/view/home/casino/fun_target/widget/fun_target_wheel.dart';
import 'package:provider/provider.dart';

import '../triple_chance/widgets/exit_pop_up.dart';

class FunTarget extends StatefulWidget {
  const FunTarget({super.key});

  @override
  State<FunTarget> createState() => _FunTargetState();
}

class _FunTargetState extends State<FunTarget> {
  @override
  void initState() {
    super.initState();
    OrientationLandscapeUtil.setLandscapeOrientation();
    final resTimer = Provider.of<FunTargetController>(context, listen: false);

    resTimer.connectToServer(context);
    final funLastResultViewModel =
        Provider.of<FunLastResultViewModel>(context, listen: false);
    funLastResultViewModel.funLastResultApi(false, context);
  }
  @override
  Widget build(BuildContext context) {
    return Consumer<FunTargetController>(builder: (context, ftc, child) {
      return PopScope(
        canPop: false,
        onPopInvoked: (didPop) {
          showDialog(
            context: context,
            barrierColor: Colors.transparent,
            builder: (BuildContext context) {
              return ExitPopUp(
                  title: 'Are you sure you want to\ngo to Lobby?',
                  yes: () {
                    // Dashboard screen
                    OrientationPortraitUtil.setPortraitOrientation();
                    ftc.disConnectToServer(context);
                    ftc.clearAll(context);
                    NavigateToBottom.navigateToAccount(context);
                  },
                image: const DecorationImage(
                    image: AssetImage(Assets.funTargetCloseBg), fit: BoxFit.fill),
              );
            },
          );
        },
        child: Scaffold(
          backgroundColor: FunTargetColor.darkBlackColor,
          body: Center(
            child: CustomContainer(
              widths:width,
              padding:
                  const EdgeInsets.only(left: 0, right: 0, top: 0, bottom: 3),
              alignment: Alignment.center,
              image: const DecorationImage(
                  image: AssetImage(Assets.funTargetHomeBgFun), fit: BoxFit.cover),
              height: height,
              child: Stack(
                alignment: Alignment.topCenter,
                children: <Widget>[
                  Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      sectionOne(ftc),
                      const Spacer(),
                      buildBetItem(ftc),
                      sectionFour(ftc),
                    ],
                  ),
                  CustomContainer(
                    padding: const EdgeInsets.only(top: 0),
                    height: width / 3.2,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        FunTargetWheel(
                          controller: ftc,
                          pathImage: Assets.funTargetBadaChakra,
                          withWheel: width / 1.5,
                          pieces: 20,
                        ),
                        CustomContainer(
                            alignment: Alignment.center,
                            widths: width / 11,
                            child: ftc.wheelCenterGif == false
                                ? Image.asset(Assets.funTargetStaticCoin)
                                : Image.asset(Assets.funTargetMain))
                      ],
                    ),
                  ),
                  Positioned(
                    top: -9,
                    child: CustomContainer(
                      widths: width / 16,
                      height: width / 21,
                      clipBehavior: Clip.none,
                      image: const DecorationImage(
                          image: AssetImage(
                            Assets.funTargetScorpio,
                          ),
                          fit: BoxFit.fill),
                    ),
                  ),
                  Positioned(top: height/ 2.9, child: sectionTwo(ftc)),
                  Positioned(
                      top: height/ 2.15,
                      left: width / 2.4,
                      child: const BlinkingStar()),
                  Positioned(
                      top: height/ 2.2,
                      left: width / 2.8,
                      child: const BlinkingStar()),
                  Positioned(
                      top: height/ 2,
                      left: width / 4.5,
                      child: const BlinkingStar()),
                  Positioned(
                      top: height/ 2.3,
                      left: width / 4,
                      child: const BlinkingStar()),
                  Positioned(
                      top: height/ 3.03,
                      left: width / 3.6,
                      child: const BlinkingStar()),
                  Positioned(
                      top: height/ 2,
                      right: width / 4.5,
                      child: const BlinkingStar()),
                  Positioned(
                      top: height/ 2.3,
                      right: width / 4,
                      child: const BlinkingStar()),
                  Positioned(
                      top: height/ 3.03,
                      right: width / 3.6,
                      child: const BlinkingStar()),
                  Positioned(
                      top: height/ 2.6,
                      right: width / 3,
                      child: const BlinkingStar()),
                  Positioned(
                      top: height/ 2.6,
                      left: width / 3,
                      child: const BlinkingStar()),
                  Positioned(
                      top: height/ 2.15,
                      right: width / 3.3,
                      child: const BlinkingStar()),
                  Positioned(
                      top: height/ 2.15,
                      left: width / 3.3,
                      child: const BlinkingStar()),
                  Positioned(
                      top: height/ 1.83,
                      left: width / 24,
                      child: const BlinkingStar()),
                  Positioned(
                      top: height/ 1.75,
                      left: width / 9,
                      child: const BlinkingStar()),
                  Positioned(
                      top: height/ 1.7,
                      left: width / 5.5,
                      child: const BlinkingStar()),
                  Positioned(
                      top: height/ 1.65,
                      left: width / 4,
                      child: const BlinkingStar()),
                  Positioned(
                      top: height/ 1.83,
                      right: width / 24,
                      child: const BlinkingStar()),
                  Positioned(
                      top: height/ 1.75,
                      right: width / 9,
                      child: const BlinkingStar()),
                  Positioned(
                      top: height/ 1.7,
                      right: width / 5.5,
                      child: const BlinkingStar()),
                  Positioned(
                      top: height/ 1.65,
                      right: width / 3.8,
                      child: const BlinkingStar()),
                  Positioned(
                      top: height/ 1.68,
                      right: width / 2.105,
                      child: const BlinkingStar()),
                  Positioned(
                      top: height/ 1.68,
                      left: width / 2.105,
                      child: const BlinkingStar()),
                  Positioned(
                      top: height/ 1.46,
                      right: width / 2.05,
                      child: const BlinkingStar()),
                  Positioned(
                      top: height/ 1.46,
                      left: width / 2.05,
                      child: const BlinkingStar()),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }

  Widget sectionOne(FunTargetController ftc) {
    final funLastResultViewModel = Provider.of<FunLastResultViewModel>(context);
    final fTWinAViewModel = Provider.of<FTWinAViewModel>(context);
    final profileVieModel=Provider.of<ProfileViewModel>(context);
    return CustomContainer(
      padding: const EdgeInsets.only(top: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              yellowButton(
                  SmallText(
                    title: profileVieModel.balance.toString(),
                    textColor: FunTargetColor.textColorBrown,
                    style: TextStyle(
                        fontSize: width / 55,
                        fontWeight: FontWeight.bold,
                        fontStyle: FontStyle.normal,
                        color: FunTargetColor.textColorBrown,
                        fontFamily: 'DMSerif'),
                  ),
                  "Score",
                  const EdgeInsets.only(left: 10)),
              SizedBox(
                height: height/ 20,
              ),
              Stack(
                children: [
                  BlinkingTimerBg(
                    isTimeToStartBlinking: ftc.isTimerBlink,
                  ),
                  yellowButton(
                      SmallText(
                        title: ftc.timerStatus == 1
                            ? "00 : ${ftc.betTimer.toString().padLeft(2, '0')}"
                            : "Waiting",
                        textColor: Colors.brown,
                        fontWeight: FontWeight.bold,
                        style: TextStyle(
                            height: 0.6,
                            fontFamily: "digital",
                            fontSize: width / 50,
                            fontWeight: FontWeight.w900,
                            fontStyle: FontStyle.normal,
                            color: Colors.brown),
                      ),
                      "Time",
                      const EdgeInsets.only(left: 10)),
                ],
              ),
              SizedBox(
                height: height/ 20,
              ),
            ],
          ),
          const Spacer(),
          const Spacer(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              yellowButton(
                  SmallText(
                      title: fTWinAViewModel.winAmount.toString(),
                      style: TextStyle(
                          fontSize: width / 55,
                          fontStyle: FontStyle.normal,
                          fontWeight: FontWeight.bold,
                          color: FunTargetColor.textColorBrown,
                          fontFamily: 'DMSerif')),
                  "Winner",
                  const EdgeInsets.only(right: 10)),
              SizedBox(
                height: height/ 20,
              ),
              yellowButton(
                  Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 5),
                      child: ListView.builder(
                          reverse: true,
                          shrinkWrap: true,
                          scrollDirection: Axis.horizontal,
                          itemCount:
                              funLastResultViewModel.funLastResultList.length,
                          itemBuilder: (context, index) {
                            final redData =
                                funLastResultViewModel.funLastResultList[index];
                            return Padding(
                              padding:
                                  EdgeInsets.symmetric(horizontal: width / 310),
                              child: SmallText(
                                  title: redData.number.toString(),
                                  style: TextStyle(
                                      fontSize: width / 58,
                                      fontWeight: FontWeight.bold,
                                      fontStyle: FontStyle.normal,
                                      color: FunTargetColor.textColorBrown,
                                      fontFamily: 'DMSerif')),
                            );
                          })),
                  "Last 10 Data",
                  const EdgeInsets.only(right: 10)),
              SizedBox(
                height: height/ 20,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget sectionTwo(FunTargetController ftc) {
    final addBetViewModel = Provider.of<AddBetViewModel>(context);
    final takeAmountViewModal = Provider.of<TakeAmountViewModal>(context);
    final fTWinAViewModel = Provider.of<FTWinAViewModel>(context);

    return CustomContainer(
      padding: const EdgeInsets.only(top: 8),
      clipBehavior: Clip.none,
      height: height/ 2.4,
      widths: width,
      image: const DecorationImage(
        image: AssetImage(Assets.funTargetBadge),
        fit: BoxFit.fill,
      ),
      alignment: Alignment.bottomCenter,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Transform(
                transform: Matrix4.identity()..rotateX(0.8),
                alignment: FractionalOffset.center,
                child: sideButtons(
                  const BorderRadius.only(
                    topRight: Radius.circular(30),
                    bottomRight: Radius.circular(40),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: List.generate(
                      4,
                      (index) {
                        final resData = ftc.coinList[index];
                        return InkWell(
                          onTap: () {
                            setState(() {
                              ftc.selectChipValue = resData.value;
                            });
                          },
                          child: CustomContainer(
                            alignment: Alignment.topCenter,
                            borderRadius: BorderRadius.circular(60),
                            border: ftc.selectChipValue == resData.value
                                ? Border.all(color: Colors.yellow, width: 1.5)
                                : null,
                            widths: width / 23,
                            height: height/ 15,
                            image: DecorationImage(
                                image: AssetImage(resData.image),
                                fit: BoxFit.fill),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
              Row(
                children: [
                  InkWell(
                    onTap: () {
                      takeAmountViewModal.takeAmountApi(fTWinAViewModel.winAmount, context);
                      if (kDebugMode) {
                        print("winAmount ${fTWinAViewModel.winAmount}");
                      }
                    },
                    child: const BlinkingTakeOption(
                      isSide: "left",
                      isTimeToStartBlinking: true,
                    ),
                  ),
                  const SizedBox(width: 15),
                  InkWell(
                    onTap: () {
                      if (ftc.bets.isNotEmpty && !ftc.isBetAccept) {
                        ftc.clearAll(context);
                      } else {
                        if (kDebugMode) {
                          print("c't cancel bet!");
                        }
                      }
                    },
                    child: BlinkingCancelRepeat(
                      isSide: "left",
                      title: "Cancel Bet",
                      isTimeToStartBlinking:
                          ftc.bets.isNotEmpty && !ftc.isBetAccept,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Transform(
                transform: Matrix4.identity()..rotateX(0.8),
                alignment: FractionalOffset.center,
                child: sideButtons(
                  const BorderRadius.only(
                    topLeft: Radius.circular(30),
                    bottomLeft: Radius.circular(40),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: List.generate(
                      4,
                      (index) {
                        final resData = ftc.coinList[index + 4];
                        return InkWell(
                          onTap: () {
                            setState(() {
                              ftc.selectChipValue = resData.value;
                            });
                          },
                          child: CustomContainer(
                            alignment: Alignment.topCenter,
                            borderRadius: BorderRadius.circular(60),
                            border: ftc.selectChipValue == resData.value
                                ? Border.all(color: Colors.yellow, width: 1.5)
                                : null,
                            widths: width / 23,
                            height: height/ 15,
                            image: DecorationImage(
                                image: AssetImage(resData.image),
                                fit: BoxFit.fill),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
              Row(
                children: [
                  InkWell(
                    onTap: () {
                      // repeat bet
                      if (ftc.bets.isEmpty &&
                          ftc.reBets.isNotEmpty &&
                          !ftc.isBetAccept) {
                        ftc.repeatBet(context);
                      } else {
                        if (kDebugMode) {
                          print('Repeat not available!');
                        }
                      }
                    },
                    child: BlinkingCancelRepeat(
                      isSide: "right",
                      title: "Repeat",
                      isTimeToStartBlinking: ftc.bets.isEmpty &&
                          ftc.reBets.isNotEmpty &&
                          !ftc.isBetAccept,
                    ),
                  ),
                  const SizedBox(width: 15),
                  InkWell(
                    onTap: () {
                      // add bet api
                      if (ftc.bets.isNotEmpty && !ftc.isBetAccept) {
                        addBetViewModel.addBetApi(ftc.bets, context);
                      } else {
                        if (kDebugMode) {
                          print('bet not added!');
                        }
                      }
                    },
                    child: BlinkingTakeOption(
                      isSide: "right",
                      isTimeToStartBlinking:
                          ftc.bets.isNotEmpty && !ftc.isBetAccept,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }


  Widget buildBetItem(FunTargetController ftc) {
    final fTWinAViewModel = Provider.of<FTWinAViewModel>(context);
    return CustomContainer(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(
            ftc.funBetIdList.length,
            (index) => InkWell(
                  onTap: () {
                    // add bet in list
                    if (ftc.timerStatus == 1 &&
                        ftc.betTimer > 5 &&
                        !ftc.isBetAccept) {
                      ftc.activeFunBet(ftc.funBetIdList[index],
                          ftc.selectChipValue, context);
                    } else {
                      if (kDebugMode) {
                        print('Please wait to complete game!');
                      }
                    }
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomContainer(
                        widths: width / 13,
                        height: width / 35,
                        alignment: Alignment.center,
                        image: const DecorationImage(
                          image: AssetImage(
                            Assets.funTargetCircleButton2,
                          ),
                          fit: BoxFit.fill,
                        ),
                        child: SmallText(
                            alignment: Alignment.center,
                            title: ftc.bets
                                    .where((e) =>
                                        e['game_id'] == ftc.funBetIdList[index])
                                    .isNotEmpty
                                ? ftc.bets
                                    .where((e) =>
                                        e['game_id'] == ftc.funBetIdList[index])
                                    .first["amount"]
                                    .toString()
                                : '',
                            fontSize: width / 60,
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: width / 60,
                                fontStyle: FontStyle.normal,
                                color: FunTargetColor.textColorBrown,
                                fontFamily: 'DMSerif')),
                      ),
                      CustomContainer(
                        padding: const EdgeInsets.all(5),
                        widths: width / 16,
                        height: width / 20,
                        image: const DecorationImage(
                          image: AssetImage(
                            Assets.funTargetCircleButton,
                          ),
                          fit: BoxFit.fill,
                        ),
                        child: BlinkingWinnerNumber(
                          isTimeToStartBlinking: ftc.funBetIdList[index] ==
                                      fTWinAViewModel.winNumber &&
                                  fTWinAViewModel.showRes
                              ? true
                              : false,
                          index: fTWinAViewModel.winNumber,
                          child: Container(
                            decoration:
                                getCoinDecoration(ftc.funBetIdList[index], ftc),
                            child: SmallText(
                                alignment: Alignment.center,
                                title: ftc.funBetIdList[index].toString(),
                                style: TextStyle(
                                    fontSize: width / 50,
                                    fontWeight: FontWeight.bold,
                                    fontStyle: FontStyle.normal,
                                    color: FunTargetColor.whiteColor,
                                    fontFamily: 'DMSerif')),
                          ),
                        ),
                      ),
                    ],
                  ),
                )),
      ),
    );
  }

  Widget sectionFour(FunTargetController ftc) {
    final fTWinAViewModel = Provider.of<FTWinAViewModel>(context);
    return CustomContainer(
      height: height/ 14.5,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CustomContainer(
            widths: width / 9,
            height: height/ 11,
            image: const DecorationImage(
                image: AssetImage(Assets.funTargetLeftTake), fit: BoxFit.fitWidth),
            child: SmallText(
              fontWeight: FontWeight.bold,
              fontSize: width / 60,
              title: ftc.totalAppliedBet.toString(),
              textColor: FunTargetColor.whiteColor,
            ),
          ),
          CustomContainer(
            height: height/ 16,
            widths: width / 2.2,
            alignment: Alignment.center,
            image: const DecorationImage(
                image: AssetImage(Assets.funTargetBottomBig),
                fit: BoxFit.fitWidth),
            child: SmallText(
              alignment: Alignment.center,
              title: fTWinAViewModel.winStatus == 1
                  ? "You are not placed bet in this match!"
                  : fTWinAViewModel.winStatus == 2
                      ? "Better luck next time!! You Loss"
                      : "Boohoo!! Congrats Winner no is ${fTWinAViewModel.winNumber.toString()}and You Won - ${fTWinAViewModel.winAmount.toString()}",
              textColor: FunTargetColor.textColorBrown,
              fontSize: width / 65,
            ),
          ),
          CustomContainer(
            onTap: () {
              // socket disconnect and sound stop
              showDialog(
                context: context,
                barrierColor: Colors.transparent,
                builder: (BuildContext context) {
                  return ExitPopUp(
                      title:
                      'Are you sure you want to\ngo to Lobby?',
                      yes: () {
                        // Dashboard screen
                        ftc.disConnectToServer(context);
                        ftc.clearAll(context);
                        NavigateToBottom.navigateToHome(context);
                      },
                    image: const DecorationImage(
                        image: AssetImage(Assets.funTargetCloseBg), fit: BoxFit.fill),
                      );
                },
              );
            },
            widths: width / 9,
            height: height/ 11,
            image: const DecorationImage(
                image: AssetImage(Assets.funTargetBetOkRight), fit: BoxFit.fitWidth),
            child: SmallText(
              fontWeight: FontWeight.bold,
              fontSize: width / 60,
              title: "Exit",
              textColor: FunTargetColor.whiteColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget yellowButton(
      Widget? innerText, outerText, EdgeInsetsGeometry padding) {
    return Padding(
      padding: padding,
      child: Column(
        children: [
          TitleStyle(
            Title: outerText,
            fontSize: width / 55,
            fontWeight: FontWeight.bold,
            lineHeight: 0.6,
          ),
          const SizedBox(
            height: 5,
          ),
          CustomContainer(
              padding: const EdgeInsets.all(2),
              widths: width / 5.8,
              height: width / 28,
              image: const DecorationImage(
                  image: AssetImage(Assets.funTargetYellowButtons), fit: BoxFit.fill),
              child: innerText)
        ],
      ),
    );
  }

  Widget sideButtons(
    BorderRadiusGeometry? borderRadius,
    Widget child,
  ) {
    return CustomContainer(
      alignment: Alignment.center,
      padding: const EdgeInsets.only(bottom: 3, top: 3),
      widths: width / 5,
      borderRadius: borderRadius,
      gradient: LinearGradient(
        colors: [
          Colors.yellow.shade400.withOpacity(0.8),
          Colors.orange.withOpacity(0.7),
        ],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ),
      child: child,
    );
  }
}
