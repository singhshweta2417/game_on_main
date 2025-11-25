import 'package:flutter/foundation.dart';
import 'package:game_on/generated/assets.dart';
import 'package:game_on/material_imports.dart';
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
import 'package:game_on/view/home/casino/triple_chance/widgets/exit_pop_up.dart';
import 'package:provider/provider.dart';

class FunTargetPortrait extends StatefulWidget {
  const FunTargetPortrait({super.key});

  @override
  State<FunTargetPortrait> createState() => _FunTargetPortraitState();
}

class _FunTargetPortraitState extends State<FunTargetPortrait> {

  @override
  void initState() {
    super.initState();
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
                  ftc.disConnectToServer(context);
                  ftc.clearAll(context);
                  NavigateToBottom.navigateToHome(context);
                },
                image: const DecorationImage(
                    image: AssetImage(Assets.funTargetCloseBg),
                    fit: BoxFit.fill),
              );
            },
          );
        },
        child: Scaffold(
          backgroundColor: FunTargetColor.darkBlackColor,
          body: Center(
            child: CustomContainer(
              alignment: Alignment.center,
              image: const DecorationImage(
                  image: AssetImage(Assets.funTargetHomeBgFun),
                  fit: BoxFit.fill),
              height: height,
              child: Stack(
                alignment: Alignment.topCenter,
                children: <Widget>[
                  Padding(
                    padding: EdgeInsets.only(top: height*0.05),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        sectionOne(ftc),
                        const Spacer(),
                        buildBetItem(ftc),
                        sectionFour(ftc),
                        SizedBox(height: height*0.02,)
                      ],
                    ),
                  ),
                  Positioned(
                    top: height * 0.3,
                    child: CustomContainer(
                      height: width * 0.5,
                      child: Stack(
                        alignment: Alignment.topCenter,
                        children: [
                          FunTargetWheel(
                            controller: ftc,
                            pathImage: Assets.funTargetBadaChakra,
                            withWheel: width * 0.5,
                            pieces: 20,
                          ),
                          CustomContainer(
                              alignment: Alignment.center,
                              widths: width * 0.1,
                              child: ftc.wheelCenterGif == false
                                  ? Image.asset(Assets.funTargetStaticCoin)
                                  : Image.asset(Assets.funTargetMain))
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    top: height * 0.29,
                    child: CustomContainer(
                      widths: width * 0.08,
                      height: height * 0.04,
                      clipBehavior: Clip.none,
                      image: const DecorationImage(
                          image: AssetImage(
                            Assets.funTargetScorpio,
                          ),
                          fit: BoxFit.fill),
                    ),
                  ),
                  Positioned(top: height * 0.4, child: sectionMidTwo()),
                  Positioned(top: height * 0.3, child: sectionTwo(ftc)),
                  Positioned(
                      top: height / 2.15,
                      left: width / 2.4,
                      child: const BlinkingStar()),
                  Positioned(
                      top: height / 2.2,
                      left: width / 2.8,
                      child: const BlinkingStar()),
                  Positioned(
                      top: height / 2,
                      left: width / 4.5,
                      child: const BlinkingStar()),
                  Positioned(
                      top: height / 2.3,
                      left: width / 4,
                      child: const BlinkingStar()),
                  Positioned(
                      top: height / 3.03,
                      left: width / 3.6,
                      child: const BlinkingStar()),
                  Positioned(
                      top: height / 2,
                      right: width / 4.5,
                      child: const BlinkingStar()),
                  Positioned(
                      top: height / 2.3,
                      right: width / 4,
                      child: const BlinkingStar()),
                  Positioned(
                      top: height / 3.03,
                      right: width / 3.6,
                      child: const BlinkingStar()),
                  Positioned(
                      top: height / 2.6,
                      right: width / 3,
                      child: const BlinkingStar()),
                  Positioned(
                      top: height / 2.6,
                      left: width / 3,
                      child: const BlinkingStar()),
                  Positioned(
                      top: height / 2.15,
                      right: width / 3.3,
                      child: const BlinkingStar()),
                  Positioned(
                      top: height / 2.15,
                      left: width / 3.3,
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
    final profileVieModel = Provider.of<ProfileViewModel>(context);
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
                        fontSize: height * 0.015,
                        fontWeight: FontWeight.bold,
                        fontStyle: FontStyle.normal,
                        color: FunTargetColor.textColorBrown,
                        fontFamily: 'DMSerif'),
                  ),
                  "Score",
                  const EdgeInsets.only(left: 10)),
              SizedBox(
                height: height * 0.05,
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
                            fontSize: height * 0.015,
                            fontWeight: FontWeight.w900,
                            fontStyle: FontStyle.normal,
                            color: Colors.brown),
                      ),
                      "Time",
                      const EdgeInsets.only(left: 10)),
                ],
              ),
            ],
          ),
          const Spacer(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              yellowButton(
                  SmallText(
                      title: fTWinAViewModel.winAmount.toString(),
                      style: TextStyle(
                          fontSize: height * 0.015,
                          fontStyle: FontStyle.normal,
                          fontWeight: FontWeight.bold,
                          color: FunTargetColor.textColorBrown,
                          fontFamily: 'DMSerif')),
                  "Winner",
                  const EdgeInsets.only(right: 10)),
              SizedBox(
                height: height * 0.05,
              ),
              yellowButton(
                  ListView.builder(
                      padding: EdgeInsets.only(right: width * 0.01),
                      reverse: true,
                      shrinkWrap: true,
                      scrollDirection: Axis.horizontal,
                      itemCount:
                      funLastResultViewModel.funLastResultList.length,
                      itemBuilder: (context, index) {
                        final redData =
                        funLastResultViewModel.funLastResultList[index];
                        return SmallText(
                            padding:
                            EdgeInsets.symmetric(horizontal: width / 310),
                            title: redData.number.toString(),
                            style: TextStyle(
                                fontSize: height * 0.015,
                                fontWeight: FontWeight.bold,
                                fontStyle: FontStyle.normal,
                                color: FunTargetColor.textColorBrown,
                                fontFamily: 'DMSerif'));
                      }),
                  "Last 10 Data",
                  const EdgeInsets.only(right: 10)),
            ],
          ),
        ],
      ),
    );
  }

  Widget sectionMidTwo() {
    return CustomContainer(
      clipBehavior: Clip.none,
      height: height * 0.28,
      widths:  height * 0.75,
      image: const DecorationImage(
        image: AssetImage(Assets.funTargetBadge),
        fit: BoxFit.fill,
      ),
      alignment: Alignment.bottomCenter,
    );
  }

  Widget sectionTwo(FunTargetController ftc) {
    final addBetViewModel = Provider.of<AddBetViewModel>(context);
    final takeAmountViewModal = Provider.of<TakeAmountViewModal>(context);
    final fTWinAViewModel = Provider.of<FTWinAViewModel>(context);

    return CustomContainer(
      clipBehavior: Clip.none,
      widths: width,
      alignment: Alignment.bottomCenter,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                            widths: width * 0.075,
                            height: height * 0.04,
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
                            widths: width * 0.075,
                            height: height * 0.04,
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
            ],
          ),
          SizedBox(height: height*0.35),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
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
          SizedBox(height: height*0.02),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              InkWell(
                onTap: () {
                  takeAmountViewModal.takeAmountApi(
                      fTWinAViewModel.winAmount, context);
                  if (kDebugMode) {
                    print("winAmount ${fTWinAViewModel.winAmount}");
                  }
                },
                child: BlinkingTakeOption(
                  width: width * 0.15,
                  height: height * 0.02,
                  isSide: "left",
                  isTimeToStartBlinking: true,
                ),
              ),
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
                    widths: width * 0.082,
                    height: height * 0.04,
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
                        fontSize: height*0.02,
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: height*0.01,
                            fontStyle: FontStyle.normal,
                            color: FunTargetColor.textColorBrown,
                            fontFamily: 'DMSerif')),
                  ),
                  CustomContainer(
                    padding: const EdgeInsets.all(5),
                    widths: width * 0.08,
                    height: height * 0.03,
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
                                fontSize:height*0.015,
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
      height: height * 0.07,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CustomContainer(
            widths: width * 0.15,
            height: height * 0.05,
            image: const DecorationImage(
                image: AssetImage(Assets.funTargetLeftTake),
                fit: BoxFit.fitWidth),
            child: SmallText(
              fontWeight: FontWeight.bold,
              fontSize: height * 0.013,
              title: ftc.totalAppliedBet.toString(),
              textColor: FunTargetColor.whiteColor,
            ),
          ),
          CustomContainer(
            height: height * 0.05,
            widths: width * 0.6,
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
              textColor: FunTargetColor.darkBlackColor,
              fontSize: height * 0.01,
              fontWeight: FontWeight.w700,
            ),
          ),
          CustomContainer(
            widths: width * 0.15,
            height: height * 0.05,
            onTap: () {
              // socket disconnect and sound stop
              showDialog(
                context: context,
                barrierColor: Colors.transparent,
                builder: (BuildContext context) {
                  return ExitPopUp(
                    title: 'Are you sure you want to\ngo to Lobby?',
                    yes: () {
                      // Dashboard screen
                      ftc.disConnectToServer(context);
                      ftc.clearAll(context);
                      NavigateToBottom.navigateToHome(context);
                    },
                    image: const DecorationImage(
                        image: AssetImage(Assets.funTargetCloseBg),
                        fit: BoxFit.fill),
                  );
                },
              );
            },
            image: const DecorationImage(
                image: AssetImage(Assets.funTargetBetOkRight),
                fit: BoxFit.fitWidth),
            child: SmallText(
              fontWeight: FontWeight.bold,
              fontSize: height * 0.013,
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
            fontSize: height * 0.02,
            fontWeight: FontWeight.bold,
            lineHeight: 0.6,
          ),
          const SizedBox(
            height: 5,
          ),
          CustomContainer(
              padding: const EdgeInsets.all(2),
              widths: width * 0.3,
              height: height * 0.03,
              image: const DecorationImage(
                  image: AssetImage(Assets.funTargetYellowButtons),
                  fit: BoxFit.fill),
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
      widths: width * 0.3,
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
