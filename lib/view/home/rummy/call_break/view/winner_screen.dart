import 'package:flutter/material.dart';
import 'package:game_on/main.dart';
import 'package:game_on/view/home/rummy/call_break/firebase_service/game_services.dart';
import 'package:game_on/view/home/rummy/call_break/res/app_color.dart';
import 'package:game_on/view/home/rummy/call_break/res/app_constant.dart';
import 'package:game_on/view/home/rummy/call_break/res/const_text.dart';
import 'package:game_on/view/home/rummy/call_break/view/all_table_screen.dart';
import 'package:game_on/view/home/rummy/call_break/view/controller/card_controller.dart';
import 'package:game_on/view/home/rummy/call_break/view_model/services/game_service_view_model.dart';
import 'package:provider/provider.dart';

class WinnerScreen extends StatefulWidget {
  const WinnerScreen({super.key});

  @override
  State<WinnerScreen> createState() => _WinnerScreenState();
}

class _WinnerScreenState extends State<WinnerScreen> {
  bool _walletUpdated = false;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final viewModel = context.read<GameServiceViewModel>();
      viewModel.loadWinnerData();
      int? status = viewModel.activeGame?[GameServices.gameStatus];
      if (status == 5) {
        viewModel.startWinnerTimer(context);
      } else if (status == 6) {
        _handleWinnerReward(viewModel);
      } else {
        debugPrint("❌ Game status is not 5 && 6. Timer not started.");
      }
    });
  }

  Future<void> _handleWinnerReward(GameServiceViewModel gameSVM) async {
    if (_walletUpdated) return; // prevent multiple triggers
    if (gameSVM.sortedPlayersData.isNotEmpty &&
        gameSVM.sortedPlayersData.first[GameServices.playerId] ==
            gameSVM.userId) {
      bool success = await gameSVM.updateWalletAmount(
        false,
        gameSVM.activeGame?[GameServices.gameInfo][GameServices.winningAmount],
      );
      if (success) {
        _walletUpdated = true;
        debugPrint("✅ Winning amount added to wallet.");
      } else {
        debugPrint("❌ Failed to add winning amount.");
      }
    }
    @override
    Widget build(BuildContext context) {
      return Scaffold(
        body: Container(
          height: screenHeight,
          width: screenWidth,
          color: AppColor.scoreBgColor,
          child: Consumer2<GameServiceViewModel, CardController>(
            builder: (context, gameVM, cardCon, child) {
              return Column(
                children: [
                  AppConstant.spaceHeight30,
                  AppConstant.spaceHeight30,
                  headingBold(
                    text:
                        gameVM.activeGame?[GameServices.gameStatus] == 5
                            ? "ROUND 1"
                            : "ROUND 2",
                    fontSize: AppConstant.fontSizeHeading,
                  ),
                  titleBold(
                    text:
                        gameSVM.sortedPlayersData.first[GameServices
                                    .playerId] ==
                                gameSVM.userId
                            ? "You won this line round"
                            : "You lost this  round",
                    color: AppColor.white,
                    fontSize: AppConstant.fontSizeThree,
                  ),
                  AppConstant.spaceHeight30,
                  ListTile(
                    minVerticalPadding: 0,
                    leading: const ConstText(text: "Name"),
                    trailing: SizedBox(
                      width: 150,
                      child: Row(
                        children: [
                          ConstText(
                            text:
                                gameVM.activeGame?[GameServices.gameStatus] == 5
                                    ? "Score"
                                    : "Amount",
                          ),
                          AppConstant.spaceWidth20,
                          const ConstText(text: "Total Score"),
                        ],
                      ),
                    ),
                  ),
                  if (gameVM.sortedPlayersData.isNotEmpty)
                    ...List.generate(gameVM.sortedPlayersData.length, (index) {
                      final data = gameVM.sortedPlayersData[index];
                      return Container(
                        height: screenHeight * 0.1,
                        width: screenWidth,
                        padding: AppPadding.screenPaddingH,
                        decoration: BoxDecoration(
                          color:
                              gameVM.userId.toString() ==
                                      data[GameServices.playerId]
                                  ? AppColor.scoreYouColor
                                  : Colors.transparent,
                          borderRadius: AppBorders.smallRadius,
                        ),

                        child: Row(
                          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            titleBold(
                              text: "${index + 1}",
                              color: AppColor.white,
                              fontSize: AppConstant.fontSizeThree,
                            ),
                            AppConstant.spaceWidth10,
                            Container(
                              height: screenHeight * 0.06,
                              width: screenHeight * 0.06,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                image: DecorationImage(
                                  image: AssetImage(
                                    data[GameServices.playerImage],
                                  ),
                                ),
                                border: Border.all(
                                  color: AppColor.white,
                                  width: 3,
                                ),
                              ),
                            ),
                            AppConstant.spaceWidth5,
                            titleBold(
                              text: data[GameServices.playerName],
                              color: AppColor.white,
                              maxLines: 1,
                            ),
                            const Spacer(),
                            Container(
                              alignment: Alignment.center,
                              width: 60,
                              child: titleBold(
                                text:
                                gameVM.activeGame != null && gameVM.activeGame![GameServices.gameStatus] == 5
                                        ?(data["score"] as double).toStringAsFixed(1)
                                        : index == 0
                                    ? (gameVM.activeGame?[GameServices.gameInfo][GameServices.winningAmount] ?? 0.0)
                                        : '0.0',
                              ),
                            ),
                            // titleBold(text:gameVM.activeGame?[GameServices.gameStatus]==5? (data["score"] as double).toStringAsFixed(1)
                            //     :index==0?gameSVM.activeGame?[GameServices.gameInfo][GameServices.winningAmount]??"0.0":"0.0":'0.0',color: AppColor.white)),
                            // AppConstant.spaceWidth20,
                            Container(
                              alignment: Alignment.center,
                              width: 100,
                              child: titleBold(
                                text: (data[GameServices.totalScore] as double)
                                    .toStringAsFixed(1),
                                color: AppColor.white,
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  AppConstant.spaceHeight30,
                  gameVM.activeGame?[GameServices.gameStatus] == 5
                      ? titleBold(
                        text: "Round 2 starts in ${gameVM.winnerCountdown}s",
                        color: AppColor.white,
                        fontSize: AppConstant.fontSizeLarge,
                      )
                      : const Text(""),
                  GestureDetector(
                    onTap: () {
                      gameVM.activeGame?[GameServices.gameStatus] == 5
                          ? gameVM.restartGameNextRound(cardCon)
                          : Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const AllTableScreen(),
                            ),
                          );
                    },
                    child: Container(
                      alignment: Alignment.center,
                      margin: AppPadding.screenPadding,
                      height: 50,
                      width: screenWidth,
                      decoration: const BoxDecoration(
                        borderRadius: AppBorders.smallRadius,
                        color: AppColor.lightGreen,
                      ),
                      child: ConstText(
                        text:
                            gameVM.activeGame?[GameServices.gameStatus] == 5
                                ? "Start Next Round"
                                : "Next Page",
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: screenHeight,
        width: screenWidth,
        color: AppColor.scoreBgColor,
        child: Consumer2<GameServiceViewModel, CardController>(
          builder: (context, gameVM, cardCon, child) {
            return Column(
              children: [
                AppConstant.spaceHeight30,
                AppConstant.spaceHeight30,
                headingBold(
                  text:
                      gameVM.activeGame?[GameServices.gameStatus] == 5
                          ? "ROUND 1"
                          : "ROUND 2",
                  fontSize: AppConstant.fontSizeHeading,
                ),
                titleBold(
                  text: "You won this line round",
                  color: AppColor.white,
                  fontSize: AppConstant.fontSizeThree,
                ),
                AppConstant.spaceHeight30,
                ListTile(
                  minVerticalPadding: 0,
                  leading: const ConstText(text: "Name"),
                  trailing: SizedBox(
                    width: 150,
                    child: Row(
                      children: [
                        const ConstText(text: "Score"),
                        AppConstant.spaceWidth20,
                        const ConstText(text: "Total Score"),
                      ],
                    ),
                  ),
                ),
                if (gameVM.sortedPlayersData.isNotEmpty)
                  ...List.generate(gameVM.sortedPlayersData.length, (index) {
                    final data = gameVM.sortedPlayersData[index];
                    return Container(
                      height: screenHeight * 0.1,
                      width: screenWidth,
                      padding: AppPadding.screenPaddingH,
                      decoration: BoxDecoration(
                        color:
                            gameVM.userId.toString() ==
                                    data[GameServices.playerId]
                                ? AppColor.scoreYouColor
                                : Colors.transparent,
                        borderRadius: AppBorders.smallRadius,
                      ),

                      child: Row(
                        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          titleBold(
                            text: "${index + 1}",
                            color: AppColor.white,
                            fontSize: AppConstant.fontSizeThree,
                          ),
                          AppConstant.spaceWidth10,
                          Container(
                            height: screenHeight * 0.06,
                            width: screenHeight * 0.06,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              image: DecorationImage(
                                image: AssetImage(
                                  data[GameServices.playerImage],
                                ),
                              ),
                              border: Border.all(
                                color: AppColor.white,
                                width: 3,
                              ),
                            ),
                          ),
                          AppConstant.spaceWidth5,
                          titleBold(
                            text: data[GameServices.playerName],
                            color: AppColor.white,
                            maxLines: 1,
                          ),
                          const Spacer(),
                          Container(
                            alignment: Alignment.center,
                            width: 60,
                            child: titleBold(
                              text: (data["score"] as double).toStringAsFixed(
                                1,
                              ),
                              color: AppColor.white,
                            ),
                          ),
                          // AppConstant.spaceWidth20,
                          Container(
                            alignment: Alignment.center,
                            width: 100,
                            child: titleBold(
                              text: (data[GameServices.totalScore] as double)
                                  .toStringAsFixed(1),
                              color: AppColor.white,
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                AppConstant.spaceHeight30,
                gameVM.activeGame?[GameServices.gameStatus] == 5
                    ? titleBold(
                      text: "Round 2 starts in ${gameVM.winnerCountdown}s",
                      color: AppColor.white,
                      fontSize: AppConstant.fontSizeLarge,
                    )
                    : const Text(""),
                GestureDetector(
                  onTap: () {
                    gameVM.activeGame?[GameServices.gameStatus] == 5
                        ? gameVM.restartGameNextRound(cardCon)
                        : Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const AllTableScreen(),
                          ),
                        );
                  },
                  child: Container(
                    alignment: Alignment.center,
                    margin: AppPadding.screenPadding,
                    height: 50,
                    width: screenWidth,
                    decoration: const BoxDecoration(
                      borderRadius: AppBorders.smallRadius,
                      color: AppColor.lightGreen,
                    ),
                    child: ConstText(
                      text:
                          gameVM.activeGame?[GameServices.gameStatus] == 5
                              ? "Start Next Round"
                              : "Next Page",
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
