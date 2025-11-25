import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:add_to_cart_animation/add_to_cart_animation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:game_on/generated/assets.dart';
import 'package:game_on/main.dart';
import 'package:game_on/res/view_model/profile_view_model.dart';
import 'package:game_on/utils/utils.dart';
import 'package:game_on/view/home/casino/andar_bahar/andar_bahar_assets.dart';
import 'package:game_on/view/home/casino/andar_bahar/constant/coins_sign_new.dart';
import 'package:game_on/view/home/casino/andar_bahar/constant/hide_coins.dart';
import 'package:game_on/view/home/casino/dragon_tiger_new/coin/set_coin.dart';
import 'package:game_on/view/home/casino/seven_up_down_new/res/widget/animated_popup.dart';
import 'package:game_on/view/home/casino/seven_up_down_new/res/widget/seven_up_loading.dart';
import 'package:game_on/view/home/casino/seven_up_down_new/seven_up_down_game_history.dart';
import 'package:game_on/view/home/casino/seven_up_down_new/view_model/seven_up_down_bet_view_model.dart';
import 'package:game_on/view/home/casino/seven_up_down_new/view_model/seven_up_down_result_view_model.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';
import 'dart:ui' as ui;

import '../../../../res/components/text_widget.dart';
import '../dragon_tiger_new/widgets/image_toast.dart';

class SevenUpDownScreen extends StatefulWidget {
  const SevenUpDownScreen({super.key});

  @override
  State<SevenUpDownScreen> createState() => _SevenUpDownScreenState();
}

class _SevenUpDownScreenState extends State<SevenUpDownScreen>
    with WidgetsBindingObserver, TickerProviderStateMixin {
  @override
  void initState() {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    startCountdown();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final resultProvider =
          Provider.of<SevenUpDownResultViewModel>(context, listen: false);
      resultProvider.sevenResultApi(context, 10);
    });
    // TODO: implement initState
    super.initState();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    //  Audio.audioPlayer.dispose();
    countdownTimer?.cancel();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    wallet = double.parse(context.read<ProfileViewModel>().balance.toString());
  }

  bool dice = false;
  int countdownSeconds = 30;
  Timer? countdownTimer;
  bool fristCome = false;

  Future<void> startCountdown() async {
    DateTime now = DateTime.now().toUtc();
    int initialSeconds = 60 - now.second; // Calculate initial remaining seconds
    setState(() {
      countdownSeconds = initialSeconds;
    });

    countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      updateUI(timer);
    });
  }

  void updateUI(Timer timer) {
    setState(() {
      if (countdownSeconds == 29) {
        wallet =
            double.parse(context.read<ProfileViewModel>().balance.toString());
        context.read<ProfileViewModel>().profileApi(context);
        if (fristCome == false) {
        } else {
          ImageToast.show(
              imagePath: Assets.dragonTigerStartBetting,
              height: 100,
              context: context);
        }
      } else if (countdownSeconds == 27) {
        generateRandomCoin();
        _addCoins(randomCoin);
      } else if (countdownSeconds == 20) {
        if (fristCome == false) {
        } else {
          ImageToast.show(
              imagePath: Assets.dragonTiger20secLeft, height: 100, context: context);
        }
      } else if (countdownSeconds == 13) {
        if (fristCome == false) {
        } else {
          ImageToast.show(
              imagePath: Assets.dragonTigerStopBetting,
              height: 100,
              context: context);
          hideButton = true;
        }
      } else if (countdownSeconds == 10) {
        if (fristCome == false) {
        } else {
          if (redCount == 0 && blueCount == 0 && greenCount == 0) {
          } else {
            final betProvider =
                Provider.of<SevenUpDownViewModel>(context, listen: false);
            betProvider.sevenUpDownBet(context, redCount.toString(),
                blueCount.toString(), greenCount.toString());
          }
        }
      } else if (countdownSeconds == 8) {
        if (fristCome == false) {
        } else {
          futurePopUp(context);
          dice = true;
        }
      } else if (countdownSeconds == 7) {
        if (fristCome == false) {
        } else {
          final resultProvider =
              Provider.of<SevenUpDownResultViewModel>(context, listen: false);
          resultProvider.sevenResultApi(context, 10);
        }
      } else if (countdownSeconds == 4) {
        wallet =
            double.parse(context.read<ProfileViewModel>().balance.toString());
      } else if (countdownSeconds == 1) {
        if (fristCome == false) {
        } else {
          hideButton = false;
          countAndCoinClear();
          Future.delayed(Duration.zero, () {
            Navigator.of(context).pop();
            dice = false;
          });
        }
        fristCome = true;
      }
      countdownSeconds = (countdownSeconds - 1) % 30;
    });
  }

  int randomCoin = 0;
  int randomPeople = 0;
  void generateRandomCoin() {
    setState(() {
      randomCoin = Random().nextInt(90) + 10;
      randomPeople = Random().nextInt(989) + 10;
    });
  }

  void countAndCoinClear() {
    setState(() {
      redCoins.clear();
      blueCoins.clear();
      greenCoins.clear();
      redCount = 0;
      blueCount = 0;
      greenCount = 0;

      coinsRed.clear();
      coinsBlue.clear();
      coinsGreen.clear();
    });
  }

  int redCount = 0;
  int blueCount = 0;
  int greenCount = 0;

  List<int> list = [1, 5, 10, 50, 100, 500, 1000];

  bool hideButton = false;
  dynamic wallet = 0;
  void deductAmount(int amountToDeduct) {
    if (wallet! >= amountToDeduct) {
      setState(() {
        wallet = (wallet! - amountToDeduct).toInt();
      });
    } else {
      Utils.flushBarErrorMessage('Insufficient funds', context);
      // Handle insufficient funds scenario, e.g., show a message to the user
    }
  }

  int selectedCart = 1;
  GlobalKey<CartIconKey> redKey = GlobalKey<CartIconKey>();
  GlobalKey<CartIconKey> greenKey = GlobalKey<CartIconKey>();
  GlobalKey<CartIconKey> blueKey = GlobalKey<CartIconKey>();
  late Function(GlobalKey<CartIconKey>) runAddToCartAnimation;

  List<Widget> redCoins = [];
  List<Widget> blueCoins = [];
  List<Widget> greenCoins = [];

  randomNo(int min, int max) {
    Random random = Random();
    return double.parse((min + random.nextInt(max - min + 1)).toString());
  }

  var _cartQuantityItems = 0;
  void listClick(GlobalKey<CartIconKey> itemKey) async {
    await runAddToCartAnimation(itemKey);
    if (selectedCart == 1 && redKey.currentState != null) {
      redKey.currentState!.runCartAnimation((++_cartQuantityItems).toString());
    } else if (selectedCart == 2 && blueKey.currentState != null) {
      blueKey.currentState!.runCartAnimation((++_cartQuantityItems).toString());
    } else if (selectedCart == 3 && greenKey.currentState != null) {
      greenKey.currentState!
          .runCartAnimation((++_cartQuantityItems).toString());
    }
  }

  List<Widget> coinsRed = [];
  List<Widget> coinsBlue = [];
  List<Widget> coinsGreen = [];
  void _addCoins(int count) {
    for (int i = 0; i < count; i++) {
      Timer(Duration(milliseconds: i * 200), () {
        setState(() {
          coinsRed.add(
            const _AnimatedCoin(
              type: 0,
            ),
          );
          coinsBlue.add(
            const _AnimatedCoin(
              type: 1,
            ),
          );
          coinsGreen.add(
            const _AnimatedCoin(
              type: 2,
            ),
          );
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return fristCome == false
        ? SevenUpLoading(time: int.parse(countdownSeconds.toString()))
        : AddToCartAnimation(
            cartKey: selectedCart == 1
                ? redKey
                : selectedCart == 2
                    ? blueKey
                    : greenKey,
            height: 15,
            width: 15,
            opacity: 0.85,
            dragAnimation: const DragToCartAnimationOptions(
              rotation: false,
            ),
            jumpAnimation: const JumpAnimationOptions(),
            createAddToCartAnimation: (runAddToCartAnimation) {
              this.runAddToCartAnimation = runAddToCartAnimation;
            },
            child: Scaffold(
                body: Container(
              height: height,
              width: width,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(Assets.sevenUpDownNewSevenBg),
                  fit: BoxFit.cover,
                ),
              ),
              child: Stack(
                children: [
                  Consumer<SevenUpDownResultViewModel>(
                      builder: (context, srv, child) {
                    return Column(
                      children: [
                        headerWidget(redCount.toString(), blueCount.toString(),
                            greenCount.toString(), srv),
                        Container(
                          height: height * 0.04,
                          width: width * 0.56,
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(
                                  AndarAssets.andarbaharGamebuttonbg),
                              fit: BoxFit.fill,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(
                                height: height / 20,
                                width: width * 0.45,
                                child: ListView.builder(
                                  itemCount: srv.sevenResultModel!.data!.length,
                                  shrinkWrap: true,
                                  scrollDirection: Axis.horizontal,
                                  itemBuilder:
                                      (BuildContext context, int index) {
                                    return Padding(
                                      padding:
                                          EdgeInsets.only(right: width * 0.02),
                                      child: Center(
                                        child: ShaderMask(
                                          shaderCallback: (Rect bounds) {
                                            int number = int.parse(srv
                                                .sevenResultModel!
                                                .data![index]
                                                .randomCard);
                                            if (number >= 2 && number <= 6) {
                                              // Red gradient for numbers between 2 to 6
                                              return ui.Gradient.linear(
                                                const Offset(0.0, 0.0),
                                                const Offset(200.0, 70.0),
                                                [Colors.red, Colors.deepOrange],
                                              );
                                            } else if (number == 7) {
                                              // Blue gradient for number 7
                                              return ui.Gradient.linear(
                                                const Offset(0.0, 0.0),
                                                const Offset(200.0, 70.0),
                                                [
                                                  Colors.blue,
                                                  Colors.deepPurple
                                                ],
                                              );
                                            } else if (number >= 8 &&
                                                number <= 12) {
                                              // Green gradient for numbers between 8 to 12
                                              return ui.Gradient.linear(
                                                const Offset(0.0, 0.0),
                                                const Offset(200.0, 70.0),
                                                [
                                                  Colors.green,
                                                  Colors.lightGreen
                                                ],
                                              );
                                            } else {
                                              // Default yellow gradient
                                              return ui.Gradient.linear(
                                                const Offset(0.0, 0.0),
                                                const Offset(200.0, 70.0),
                                                [
                                                  Colors.amber,
                                                  Colors.deepOrange
                                                ],
                                              );
                                            }
                                          },
                                          child: Text(
                                            srv.sevenResultModel!.data![index]
                                                .randomCard,
                                            style: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w900,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                              Image.asset(Assets.dragonTigerIcArrowZigzag,
                                  height: height * 0.03),
                            ],
                          ),
                        ),
                        Container(
                          height: height * 0.7,
                          width: width * 0.95,
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(Assets.sevenUpDownNewBoard),
                              fit: BoxFit.fill,
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                height: height * 0.14,
                                width: width * 0.4,
                                margin: const EdgeInsets.all(8),
                                decoration: const BoxDecoration(
                                  image: DecorationImage(
                                    image: AssetImage(
                                        Assets.sevenUpDownNewRedBoard),
                                    fit: BoxFit.fill,
                                  ),
                                ),
                                child: SizedBox(
                                  height: height * 0.24,
                                  width: width * 0.35,
                                  child: InkWell(
                                    onTap: () {
                                      setState(() {
                                        selectedCart = 1;
                                      });
                                    },
                                    child: Container(
                                      key: redKey,
                                      height: height * 0.24,
                                      width: width * 0.35,
                                      decoration: BoxDecoration(
                                        //color: Colors.indigo,
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(
                                          width: 2,
                                          color: selectedCart == 1
                                              ? Colors.green
                                              : Colors.transparent,
                                        ),
                                        color: selectedCart == 1
                                            ? Colors.blue.withOpacity(0.5)
                                            : null,
                                      ),
                                      child: Stack(
                                        clipBehavior: Clip.none,
                                        children: [
                                          Positioned(
                                            left: -100,
                                            top: 1,
                                            child: Stack(
                                              children: coinsRed,
                                            ),
                                          ),
                                          Stack(
                                            children: [
                                              for (var data in redCoins) data,
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Container(
                                height: height * 0.12,
                                width: width * 0.4,
                                margin: const EdgeInsets.all(10),
                                decoration: const BoxDecoration(
                                  image: DecorationImage(
                                    image: AssetImage(
                                        Assets.sevenUpDownNewBlueBoard),
                                    fit: BoxFit.fill,
                                  ),
                                ),
                                child: SizedBox(
                                  height: height * 0.24,
                                  width: width * 0.35,
                                  child: InkWell(
                                    onTap: () {
                                      setState(() {
                                        selectedCart = 2;
                                      });
                                    },
                                    child: Container(
                                      key: blueKey,
                                      height: height * 0.24,
                                      width: width * 0.35,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(
                                          width: 2,
                                          color: selectedCart == 2
                                              ? Colors.green
                                              : Colors.transparent,
                                        ),
                                        color: selectedCart == 2
                                            ? Colors.blue.withOpacity(0.5)
                                            : null,
                                      ),
                                      child: Stack(
                                        clipBehavior: Clip.none,
                                        children: [
                                          Positioned(
                                            left: -105,
                                            top: 2,
                                            child: Stack(
                                              children: coinsBlue,
                                            ),
                                          ),
                                          Stack(
                                            children: [
                                              for (var data in blueCoins) data,
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Container(
                                height: height * 0.12,
                                width: width * 0.4,
                                margin: const EdgeInsets.all(10),
                                decoration: const BoxDecoration(
                                  image: DecorationImage(
                                    image: AssetImage(
                                        Assets.sevenUpDownNewGreenBoard),
                                    fit: BoxFit.fill,
                                  ),
                                ),
                                child: SizedBox(
                                  height: height * 0.24,
                                  width: width * 0.35,
                                  child: InkWell(
                                    onTap: () {
                                      setState(() {
                                        selectedCart = 3;
                                      });
                                    },
                                    child: Container(
                                      key: greenKey,
                                      height: height * 0.24,
                                      width: width * 0.35,
                                      decoration: BoxDecoration(
                                        //color: Colors.indigo,

                                        borderRadius: BorderRadius.circular(10),

                                        border: Border.all(
                                          width: 2,
                                          color: selectedCart == 3
                                              ? Colors.green
                                              : Colors.transparent,
                                        ),
                                        color: selectedCart == 3
                                            ? Colors.blue.withOpacity(0.5)
                                            : null,
                                      ),
                                      child: Stack(
                                        clipBehavior: Clip.none,
                                        children: [
                                          Positioned(
                                            left: -100,
                                            top: 3,
                                            child: Stack(
                                              children: coinsGreen,
                                            ),
                                          ),
                                          Stack(
                                            children: [
                                              for (var data in greenCoins) data,
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          // color: Colors.red,
                        ),
                        const Spacer(),
                        walletRefresh(),
                        betAmount()
                      ],
                    );
                  }),
                  dice == false
                      ? Positioned(
                          left: width * 0.58,
                          child: Container(
                            height: height * 0.13,
                            width: width * 0.07,
                            decoration: const BoxDecoration(
                                image: DecorationImage(
                                    image: AssetImage(
                                        Assets.sevenUpDownNewDiceTwo))),
                          ),
                        )
                      : Container()
                ],
              ),
            )),
          );
  }

  Widget headerWidget(String redCount, String blueCount, String greenCount,
      SevenUpDownResultViewModel srv) {
    return SizedBox(
      height: height * 0.094,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(
              top: height * 0.02,
              left: width * 0.03,
            ),
            child: InkWell(
              onTap: () {
                Navigator.pop(context);
              },
              child: Container(
                height: height * 0.03,
                width: width * 0.07,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(AndarAssets.andarbaharBack),
                    fit: BoxFit.fill,
                  ),
                ),
              ),
            ),
          ),
          Container(
            height: height * 0.084,
            width: width * 0.2,
            padding: const EdgeInsets.all(5),
            margin: const EdgeInsets.all(2),
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage(Assets.dragonTigerRupeePanel),
                fit: BoxFit.fill,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                textWidget(
                  text: "${srv.sevenResultModel!.data!.first.gamesNo + 1}",
                  fontSize: 10,
                  color: Colors.white,
                ),
                headerBlueBoxWidget(redCount, Colors.red),
                headerBlueBoxWidget(blueCount, Colors.blue),
                headerBlueBoxWidget(greenCount, Colors.green),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget headerBlueBoxWidget(String count, Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        CircleAvatar(radius: height * 0.0085, backgroundColor: color),
        Text(
          count,
          style: const TextStyle(
              fontSize: 9, fontWeight: FontWeight.w800, color: Colors.white),
        ),
      ],
    );
  }

  Widget betAmount() {
    return SizedBox(
      height: height * 0.08,
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: list.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, int index) {
          final GlobalKey<CartIconKey> itemKey = GlobalKey<CartIconKey>();
          return hideButton == true
              ? HideCoins(list[index])
              : InkWell(
                  onTap: () async {
                    wallet == null
                        ? Utils.flushBarErrorMessage(
                            'Please Recharge', context)
                        : wallet! < list[index]
                            ? Utils.flushBarErrorMessage(
                                'Low Balance', context)
                            : Future.delayed(const Duration(milliseconds: 1500),
                                () {
                                if (selectedCart == 1) {
                                  redCoins.add(Positioned(
                                      left: randomNo(1, 70),
                                      top: randomNo(10, 70),
                                      child: CoindesignNew(list[index])));
                                } else if (selectedCart == 2) {
                                  blueCoins.add(Positioned(
                                      left: randomNo(1, 70),
                                      top: randomNo(20, 70),
                                      child: CoindesignNew(list[index])));
                                } else if (selectedCart == 3) {
                                  greenCoins.add(Positioned(
                                      left: randomNo(1, 70),
                                      top: randomNo(10, 70),
                                      child: CoindesignNew(list[index])));
                                }
                                setState(() {
                                  if (selectedCart == 1) {
                                    redCount = redCount + list[index];
                                  } else if (selectedCart == 2) {
                                    blueCount = blueCount + list[index];
                                  } else {
                                    greenCount = greenCount + list[index];
                                  }
                                });
                              });
                    wallet! < list[index] ? '' : listClick(itemKey);

                    deductAmount(
                      list[index],
                    );
                  },
                  child: Container(
                      key: itemKey, child: CoindesignNew(list[index])),
                );
        },
      ),
    );
  }

  Widget walletRefresh() {
    return SizedBox(
      height: height * 0.06,
      width: width * 0.79,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Container(
            height: height * 0.035,
            width: width * 0.07,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage(AndarAssets.andarbaharIcOnlineUser),
                fit: BoxFit.fill,
              ),
            ),
          ),
          Text(
            randomPeople.toString(),
            style: const TextStyle(
                fontSize: 13, fontWeight: FontWeight.w700, color: Colors.white),
          ),
          Container(
            height: height * 0.043,
            width: width * 0.43,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage(Assets.redBlackImgBrDo),
                fit: BoxFit.fill,
              ),
            ),
            child: Row(
              children: [
                SizedBox(
                  height: height * 0.036,
                  width: width * 0.29,
                  child: Center(
                      child: Text(
                    wallet.toString(),
                    style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        color: Colors.white),
                  )),
                ),
                InkWell(
                  onTap: () {
                    final profileProvider =
                        Provider.of<ProfileViewModel>(context, listen: false);
                    profileProvider.profileApi(context);
                    Utils.flushBarSuccessMessage(
                        "Wallet refresh successfully", context);
                  },
                  child: Container(
                    height: height * 0.03,
                    width: width * 0.06,
                    margin: EdgeInsets.only(left: width * 0.04),
                    decoration: const BoxDecoration(
                        image: DecorationImage(
                            image: AssetImage(Assets.imagesReload),
                            fit: BoxFit.fill)),
                  ),
                ),
              ],
            ),
          ),
          InkWell(
            onTap: () {
              Navigator.push(
                  context,
                  PageTransition(
                      child: const SevenUpDownGameHistoryScreen(),
                      type: PageTransitionType.topToBottom,
                      duration: const Duration(milliseconds: 500)));
            },
            child: Container(
              height: height * 0.04,
              width: height * 0.045,
              decoration: const BoxDecoration(
                  image: DecorationImage(
                image: AssetImage(Assets.headTailBetHistory),
                fit: BoxFit.fill,
              )),
            ),
          ),
          Container(
            height: height * 0.05,
            width: width * 0.09,
            decoration: const BoxDecoration(
              image: DecorationImage(
                  fit: BoxFit.fill, image: AssetImage(Assets.dragonTigerWatch)),
            ),
            child: Center(
                child: Text(
              countdownSeconds.toString(),
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w900),
            )),
          ),
        ],
      ),
    );
  }

  Future<void> futurePopUp(BuildContext context) async {
    final resultProvider =
        Provider.of<SevenUpDownResultViewModel>(context, listen: false);
    final List<dynamic> cardImage =
        json.decode(resultProvider.sevenResultModel!.data!.first.json2);

    showDialog(
      context: context,
      builder: (context) {
        return FutureBuilder(
          future: Future.delayed(const Duration(seconds: 3)),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.done) {
              // Update the content after 3 seconds
              return AlertDialog(
                  backgroundColor: Colors.transparent,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(20)),
                  ),
                  content: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          height: height * 0.08,
                          width: width * 0.12,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                                image: NetworkImage(cardImage[0]),
                                fit: BoxFit.fill),
                          ),
                        ),
                        Container(
                          height: height * 0.08,
                          width: width * 0.12,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                                image: NetworkImage(cardImage[1]),
                                fit: BoxFit.fill),
                          ),
                        ),
                      ],
                    ),
                  ));
            } else {
              // Show the initial content
              return const CustomPopup();
            }
          },
        );
      },
    );
  }
}

class _AnimatedCoin extends StatefulWidget {
  final int type;

  const _AnimatedCoin({required this.type});
  @override
  _AnimatedCoinState createState() => _AnimatedCoinState();
}

class _AnimatedCoinState extends State<_AnimatedCoin>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _animation = widget.type == 1
        ? Tween<Offset>(
            begin: const Offset(-1, 120),
            end: _randomOffset(100, 150),
          ).animate(
            CurvedAnimation(
              parent: _controller,
              curve: Curves.easeOutBack,
            ),
          )
        : _animation = widget.type == 2
            ? Tween<Offset>(
                begin: const Offset(-1, 120),
                end: _randomOffset(100, 150),
              ).animate(
                CurvedAnimation(
                  parent: _controller,
                  curve: Curves.easeOutBack,
                ),
              )
            : Tween<Offset>(
                begin: const Offset(-1, 120),
                end: _randomOffset(100, 150),
              ).animate(
                CurvedAnimation(
                  parent: _controller,
                  curve: Curves.easeOutBack,
                ),
              );
    _controller.forward();
  }

  doublePj(double start, double end) {
    Random random = Random();

    return start + random.nextDouble() * (end - start);
  }

  Offset _randomOffset(double start, double end) {
    double randomPositionX = doublePj(80, 120);
    double randomPositionY = doublePj(70, 120);
    return Offset(randomPositionX, randomPositionY);
  }

  @override
  void dispose() {
    _controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.translate(
          offset: _animation.value,
          child: const CoinSpringAnimation(),
        );
      },
    );
  }
}


