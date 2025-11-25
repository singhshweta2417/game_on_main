import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:game_on/generated/assets.dart';
import 'package:game_on/main.dart';
import 'package:game_on/res/aap_colors.dart';
import 'package:game_on/res/components/text_widget.dart';
import 'package:game_on/res/view_model/profile_view_model.dart';
import 'package:game_on/utils/utils.dart';
import 'package:game_on/view/home/mini/titli_kabootar/controller/controller.dart';
import 'package:game_on/view/home/mini/titli_kabootar/res/font_size.dart';
import 'package:game_on/view/home/mini/titli_kabootar/res/sound.dart';
import 'package:game_on/view/home/mini/titli_kabootar/res/stroke_text.dart';
import 'package:game_on/view/home/mini/titli_kabootar/view/widget/exit_game.dart';
import 'package:game_on/view/home/mini/titli_kabootar/view/widget/timer.dart';
import 'package:game_on/view/home/mini/titli_kabootar/view/widget/titli_history.dart';
import 'package:game_on/view/home/mini/titli_kabootar/view/widget/titli_result.dart';
import 'package:game_on/view/home/mini/titli_kabootar/view_model/bet_view_model.dart';
import 'package:game_on/view/home/mini/titli_kabootar/view_model/get_amount_view_model.dart';
import 'package:game_on/view/home/mini/titli_kabootar/view_model/result_view_model.dart';
import 'package:provider/provider.dart';

class TitliHomeScreen extends StatefulWidget {
  const TitliHomeScreen({super.key});

  @override
  State<TitliHomeScreen> createState() => _TitliHomeScreenState();
}

class _TitliHomeScreenState extends State<TitliHomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final resTimer = Provider.of<TitliController>(context, listen: false);
      resTimer.connectToServer(context);
      final result = Provider.of<ResultViewModel>(context, listen: false);
      result.resultApi(context);
      final getAmountProvider =
          Provider.of<GetAmountViewModel>(context, listen: false);
      getAmountProvider.getAmountApi(context,
          "${(result.resultModel?.data?.first.gamesNo ?? 0) + 1}".toString());
    });
  }

  @override
  void dispose() {
    Audio.audioPlayers.stop();
    Audio.audioPlayers.dispose();
    Audio.audioPlayers.pause();
    super.dispose();
  }

  @override
  Widget build(context) {
    final tc = Provider.of<TitliController>(context);
    final profile = Provider.of<ProfileViewModel>(context);
    final betViewModel = Provider.of<BetViewModel>(context);
    return PopScope(
      canPop: false,
      onPopInvoked: (_) {
        Audio.audioPlayers.stop();
        showDialog(
          context: context,
          barrierColor: Colors.transparent,
          builder: (BuildContext context) {
            return const ExitTitliGame();
          },
        );
      },
      child: Scaffold(
        body: Container(
          height: height,
          width: width,
          decoration: const BoxDecoration(
            image: DecorationImage(
                image: AssetImage(Assets.titliBg), fit: BoxFit.fill),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              spaceHeight10,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    height: height * 0.045,
                    width: width * 0.3,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                          image: AssetImage(Assets.titliBalance),
                          fit: BoxFit.fill),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        textWidget(
                            text:"BALANCE: ${profile.balance}",
                          fontSize: 9,
                          textAlign: TextAlign.center,
                          fontWeight: FontWeight.bold,
                          color: AppColors.white,),
                        Image(
                          image: const AssetImage(Assets.imagesBitCoin),
                          height: height * 0.02,
                          width: width * 0.02,
                        ),
                        InkWell(
                            onTap: () {
                              Utils.flushBarSuccessMessage(
                                  "Wallet Refresh Successfully", context);
                              final profile = Provider.of<ProfileViewModel>(
                                  context,
                                  listen: false);
                              profile.profileApi(context);
                            },
                            child: const Icon(
                              Icons.refresh,
                              color: AppColors.white,
                              size: 15,
                            ))
                      ],
                    ),
                  ),
                  Container(
                    height: height * 0.04,
                    width: width * 0.35,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                        image: DecorationImage(
                            image: AssetImage(Assets.titliBalance),
                            fit: BoxFit.fill)),
                    child:textWidget(
                        text:tc.timerStatus == 1 && tc.timerBetTime == 75
                            ? "No more Play"
                            : tc.timerStatus == 1 &&
                            (tc.timerBetTime <= 10 &&
                                tc.timerBetTime >= 1)
                            ? "Bet Successfully Placed!"
                            : tc.timerStatus == 2
                            ? "Result Announcement"
                            : "Place Your Chips",
                      fontSize: 8,
                      fontWeight: FontWeight.bold,
                      textAlign: TextAlign.center,
                      color: tc.timerStatus == 1 && tc.timerBetTime == 75
                          ? AppColors.green
                          : tc.timerStatus == 1 &&
                          (tc.timerBetTime <= 10 &&
                              tc.timerBetTime >= 1)
                          ? AppColors.green
                          : tc.timerStatus == 2
                          ? AppColors.green
                          : AppColors.green,),
                  ),
                  InkWell(
                    onTap: () {
                      playTTSMessage("Are you sure you want to exit this game");
                      showDialog(
                        barrierDismissible: false,
                        context: context,
                        builder: (BuildContext context) {
                          return const ExitTitliGame();
                        },
                      );
                    },
                    child: Container(
                      height: height * 0.04,
                      width: width * 0.08,
                      margin: const EdgeInsets.all(3),
                      decoration: const BoxDecoration(
                          image: DecorationImage(
                              image: AssetImage(Assets.titliCancel),
                              fit: BoxFit.fill)),
                    ),
                  )
                ],
              ),
              spaceHeight50,
              Container(
                height: height * 0.2,
                width: width,
                alignment: Alignment.center,
                padding: EdgeInsets.symmetric(horizontal: width * 0.16),
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(Assets.titliBoard),
                    fit: BoxFit.fill,
                  ),
                ),
                child: Wrap(
                  alignment: WrapAlignment.center,
                  spacing: width * 0.03,
                  runSpacing: height * 0.01,
                  children: List.generate(tc.cardList.length, (index) {
                    return GestureDetector(
                      onTap: () {
                        if (tc.addTitliBets.isEmpty && tc.resetOne == true) {
                          tc.setResetOne(false);
                        }
                        if (kDebugMode) {
                          print(tc.cardList[index].id);
                          print(tc.selectedValue);
                        }
                        tc.titliAddBet(tc.cardList[index].id, tc.selectedValue,
                            index, context);
                      },
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Container(
                                alignment: Alignment.center,
                                width: width * 0.075,
                                height: height * 0.04,
                                decoration: BoxDecoration(
                                  image: DecorationImage(
                                    image: AssetImage(tc.cardList[index].image),
                                    fit: BoxFit.fill,
                                  ),
                                  borderRadius: BorderRadius.circular(10),
                                  boxShadow: const [
                                    BoxShadow(
                                      color: Colors.black26,
                                      blurRadius: 4,
                                      offset: Offset(2, 2),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                height: height * 0.01,
                                width: width * 0.08,
                                decoration:
                                    const BoxDecoration(color: Colors.white),
                                child: Stack(
                                  clipBehavior: Clip.none,
                                  alignment: Alignment.center,
                                  children: tc.addTitliBets
                                          .where((value) =>
                                              value['number'] ==
                                              tc.cardList[index].id)
                                          .isNotEmpty
                                      ? tc.addTitliBets
                                          .where((e) =>
                                              e['number'] ==
                                              tc.cardList[index].id)
                                          .map((bet) {
                                          return Positioned(
                                            bottom: height *
                                                0.001 *
                                                tc.addTitliBets.indexOf(bet),
                                            child: Container(
                                              alignment: Alignment.center,
                                              height: height * 0.03,
                                              width: height * 0.03,
                                              decoration: getBoxDecoration(
                                                  bet["amount"]!),
                                              child: Text(
                                                bet["amount"].toString(),
                                                style: TextStyle(
                                                  fontSize: bet["amount"]
                                                              .toString()
                                                              .length <
                                                          3
                                                      ? 10
                                                      : 7,
                                                  color: AppColors.white,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ),
                                          );
                                        }).toList()
                                      : [Container()], // Empty state
                                ),
                              ),
                            ],
                          ),

                          if (tc.isSparkling &&
                              tc.winningItem == tc.cardList[index].id)
                            Positioned.fill(
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border.all(
                                      color: Colors.yellow, width: 2),
                                  borderRadius: BorderRadius.circular(10),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.yellow
                                          .withAlpha((244 * 0.5).toInt()),
                                      blurRadius: 10,
                                      spreadRadius: 5,
                                    ),
                                  ],
                                ),
                              ),
                            ),

                          // Winning Effect - Solid Highlight
                          if (!tc.isSparkling &&
                              tc.winningItem == tc.cardList[index].id)
                            Positioned.fill(
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border.all(
                                      color: Colors.yellow, width: 2),
                                  borderRadius: BorderRadius.circular(10),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.yellow
                                          .withAlpha((244 * 0.5).toInt()),
                                      blurRadius: 20,
                                      spreadRadius: 8,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                        ],
                      ),
                    );
                  }),
                ),
              ),
              spaceHeight20,
              const TitliResultScreen(),
              spaceHeight50,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  InkWell(
                    onTap: () {
                      Audio.playSpinMusic(Assets.musicPlaceChip);
                      showDialog(
                        barrierDismissible: false,
                        context: context,
                        builder: (BuildContext context) {
                          return const TitliHistoryPage();
                        },
                      );
                    },
                    child: Image.asset(
                      Assets.titliInfoIcon,
                      height: height * 0.03,
                    ),
                  ),
                  Stack(
                    children: [
                      InkWell(
                        onTap: () {
                          betViewModel.titliBetApi(tc.addTitliBets, context);
                          Audio.playSpinMusic(Assets.musicPlaceChip);

                          if (kDebugMode) {
                            print(tc.addTitliBets);
                            print("addTitliBets");
                          }
                        },
                        child: Container(
                          height: height * 0.05,
                          width: width * 0.15,
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(Assets.titliBet),
                              fit: BoxFit.fill,
                            ),
                          ),
                        ),
                      ),
                      if (tc.addTitliBets.isEmpty &&
                          (tc.timerStatus == 2 ||
                              (tc.timerStatus == 1 &&
                                  tc.timerBetTime <= 10 &&
                                  tc.timerBetTime >= 0)))
                        shadowContainer(context),
                    ],
                  ),
                  Container(
                    height: height * 0.05,
                    width: width * 0.2,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(Assets.titliButton),
                        fit: BoxFit.fill,
                      ),
                    ),
                    alignment: Alignment.center,
                    child: const StrokeText(
                      textAlign: TextAlign.center,
                      text: "Claim",
                      fontSize: 12,
                      strokeWidth: 1,
                      textColor: AppColors.white,
                    ),
                  )
                ],
              ),
              spaceHeight20,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  spaceWidth10,
                  Stack(
                    children: [
                      InkWell(
                        onTap: () {
                          if (tc.addTitliBets.isNotEmpty) {
                            tc.placeBet(
                                tc.addTitliBets, context);
                            // Place the bet
                            Audio.playSpinMusic(Assets.musicPlaceChip);
                          } else {
                            Utils.flushBarSuccessMessage(
                                "No Previous bet placed to be rebate", context);
                          }
                          // Play sound
                        },
                        child: Container(
                          height: height * 0.05,
                          width: width * 0.2,
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(Assets.titliRepeat),
                              fit: BoxFit.fill,
                            ),
                          ),
                        ),
                      ),
                      if (tc.addTitliBets.isEmpty &&
                          (tc.timerStatus == 2 ||
                              (tc.timerStatus == 1 &&
                                  tc.timerBetTime <= 10 &&
                                  tc.timerBetTime >= 0)))
                        shadowContainer(context)
                    ],
                  ),
                  SizedBox(width: width * 0.02),
                  Stack(
                    children: [
                      InkWell(
                        onTap: () {
                          if (tc.addTitliBets.isNotEmpty) {
                            tc.doubleUpBet(
                                context); // Double the bet and place it
                            Audio.playSpinMusic(Assets.musicPlaceChip);
                          } else {
                            Utils.flushBarSuccessMessage(
                                "No Previous Bet Placed to be Double Up",
                                context);
                          }
                        },
                        child: Container(
                          height: height * 0.05,
                          width: width * 0.2,
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(Assets.titliDoubleUp),
                              fit: BoxFit.fill,
                            ),
                          ),
                        ),
                      ),
                      if (tc.addTitliBets.isEmpty &&
                          (tc.timerStatus == 2 ||
                              (tc.timerStatus == 1 &&
                                  tc.timerBetTime <= 10 &&
                                  tc.timerBetTime >= 0)))
                        shadowContainer(context)
                    ],
                  ),
                  SizedBox(width: width * 0.02),
                  Stack(
                    children: [
                      InkWell(
                        onTap: () {
                          if (tc.addTitliBets.isNotEmpty) {
                            tc.clearAllBet(context);
                            Audio.playSpinMusic(Assets.musicPlaceChip);
                          }
                        },
                        child: Container(
                          height: height * 0.05,
                          width: width * 0.2,
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(Assets.titliClear),
                              fit: BoxFit.fill,
                            ),
                          ),
                        ),
                      ),
                      if (tc.addTitliBets.isEmpty &&
                          (tc.timerStatus == 2 ||
                              (tc.timerStatus == 1 &&
                                  tc.timerBetTime <= 10 &&
                                  tc.timerBetTime >= 0)))
                        shadowContainer(context)
                    ],
                  ),
                ],
              ),
              const Spacer(),
              const TimerScreen(),
              spaceHeight10,
            ],
          ),
        ),
      ),
    );
  }
}

BoxDecoration getBoxDecoration(int amount) {
  String assetName;

  if (amount >= 1 && amount < 2) {
    assetName = Assets.titliChip1;
  } else if (amount >= 2 && amount < 5) {
    assetName = Assets.titliChip2;
  } else if (amount >= 5 && amount < 10) {
    assetName = Assets.titliChip3;
  } else if (amount >= 10 && amount < 100) {
    assetName = Assets.titliChip4;
  } else if (amount >= 100 && amount < 500) {
    assetName = Assets.titliChip5;
  } else if (amount >= 500 && amount < 1000) {
    assetName = Assets.titliChip6;
  } else {
    assetName = Assets.titliChip7;
  }

  return BoxDecoration(
    shape: BoxShape.circle,
    image: DecorationImage(image: AssetImage(assetName), fit: BoxFit.fill),
  );
}

Widget shadowContainer(context) {
  return Container(
    height: height * 0.05,
    width: width * 0.2,
    decoration: BoxDecoration(
        color: Colors.black.withAlpha((244 * 0.5).toInt()),
        borderRadius: BorderRadius.circular(5)),
  );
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
