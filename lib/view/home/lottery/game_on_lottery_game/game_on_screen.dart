import 'dart:convert';
import 'dart:math';
import 'package:game_on/generated/assets.dart';
import 'package:game_on/material_imports.dart';
import 'package:game_on/res/aap_colors.dart';
import 'package:game_on/res/components/app_bar.dart';
import 'package:game_on/res/components/app_btn.dart';
import 'package:game_on/res/components/text_widget.dart';
import 'package:game_on/res/view_model/profile_view_model.dart';
import 'package:game_on/utils/routes/routes_name.dart';
import 'package:game_on/view/home/lottery/game_on_lottery_game/view_model/game_on_result_view_model.dart';
import 'package:game_on/view/home/lottery/game_on_lottery_game/view_model/game_socket_controller.dart';
import 'package:game_on/view/home/lottery/trx/widgets/trx_wallet.dart';
import 'package:provider/provider.dart';
import '../../../../utils/utils.dart';
import '../../mini/aviator/aviator_constant/aviator_assets.dart';

class GameOnScreen extends StatefulWidget {
  const GameOnScreen({super.key});

  @override
  State<GameOnScreen> createState() => _GameOnScreenState();
}

class _GameOnScreenState extends State<GameOnScreen> {
  List<String> ballList = [
    Assets.gameOnBall1,
    Assets.gameOnBall2,
    Assets.gameOnBall3,
    Assets.gameOnBall4,
    Assets.gameOnBall5,
    Assets.gameOnBall6,
  ];
  final random = Random();
  late int number;
  late List<int> digits;
  late int sum;
  late int subtract;

  ///
  bool showSingleContainer = false;
  List<int> list = [10, 100, 500, 1000];
  @override
  void initState() {
    super.initState();
    number = 100000 + random.nextInt(900000);
    digits = number.toString().split('').map(int.parse).toList();
    sum = digits.reduce((a, b) => a + b);
    subtract = digits.reduce((a, b) => a - b);
    digitGroups = [
      digits
    ]; // or split it however you want (e.g. [[1, 2, 3], [4, 5, 6]])
    String selectedNumberString = jsonEncode(digitGroups);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final ftc = Provider.of<GameOnController>(context, listen: false);
      ftc.connectToServer(
          selectedNumberString, selectedAmount.toString(), context);
    });
  }

  void _incrementDigit(int index) {
    setState(() {
      digits[index] = (digits[index] + 1) % 10;
      _updateCalculations();
    });
  }

  void _decrementDigit(int index) {
    setState(() {
      if (digits[index] > 0) {
        digits[index]--;
        _updateCalculations();
      }
    });
  }

  String displayedDigits = '';
  List<List<int>> digitGroups = [];
  TextEditingController amount = TextEditingController(text: '10');

  void _updateCalculations() {
    sum = digits.reduce((a, b) => a + b);
    subtract = digits.reduce((a, b) => a - b);
  }

  int value = 1;
  int selectedAmount = 10;
  void increment() {
    setState(() {
      value = value + 1;
      deductAmount();
    });
  }

  void deductAmount() {
    final userData = Provider.of<ProfileViewModel>(context, listen: false);
    int amountToDeduct = selectedAmount * value;
    if (userData.balance >= amountToDeduct) {
      setState(() {
        amount.text = (selectedAmount * value).toString();
      });
      userData.balance;
    } else {
      Utils.flushBarErrorMessage('Insufficient funds', context);
    }
  }

  void decrement() {
    setState(() {
      if (value > 0) {
        value = value - 1;
        deductAmount();
      }
    });
  }

  void selectAmount(int amount) {
    setState(() {
      selectedAmount = amount;
      value = 1;
    });
    deductAmount();
  }

  @override
  Widget build(BuildContext context) {
    final ftc = Provider.of<GameOnController>(context);
    final lucky12ResultViewModel = Provider.of<GameOnResultViewModel>(context);
    return Scaffold(
        backgroundColor: AppColors.darkColor,
        appBar: GradientAppBar(
          centerTitle: true,
          leading: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: const Icon(
                Icons.arrow_back_ios,
                color: AppColors.whiteColor,
                size: 15,
              )),
          title: textWidget(
            text: "GameOn Lottery",
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: AppColors.whiteColor,
          ),
          gradient: AppColors.secondaryAppbar,
          actions: [
            IconButton(
                onPressed: () {
                  Navigator.pushNamed(context, RoutesName.gameOnHistory);
                },
                icon: Image(
                  image: const AssetImage(Assets.andarBaharBetHistory),
                  height: height * 0.03,
                  width: width * 0.1,
                ))
          ],
        ),
        body: Container(
          padding: EdgeInsets.symmetric(horizontal: width * 0.02),
          child: ListView(
            shrinkWrap: true,
            children: [
              Sizes.spaceH10,
              const TrxWallet(),
              textWidget(
                  textAlign: TextAlign.center,
                  text: 'TOTAL JACKPOT',
                  fontWeight: FontWeight.w700,
                  color: AppColors.whiteColor,
                  fontSize: 25),
              Container(
                height: height * 0.07,
                width: width * 0.3,
                padding: EdgeInsets.symmetric(
                    horizontal: width * 0.01, vertical: height * 0.0035),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),
                    border: Border.all(color: Colors.green, width: 2)),
                child: Container(
                  alignment: Alignment.center,
                  height: height,
                  width: width,
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: textWidget(
                      textAlign: TextAlign.center,
                      text: ftc.timerBetTime != 00
                          ? "00 : ${ftc.timerBetTime.toString().padLeft(2, '0')}"
                          : 'Waiting...',
                      fontWeight: FontWeight.w700,
                      color: AppColors.blackColor,
                      fontSize: 25),
                ),
              ),
              Sizes.spaceH10,
              Container(
                height: showSingleContainer ? height * 0.4 : height * 0.3,
                width: width,
                decoration: const BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage(Assets.trxBgCut), fit: BoxFit.fill)),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        textWidget(
                            textAlign: TextAlign.center,
                            text: 'GameOn Lottery',
                            fontSize: 20,
                            fontWeight: FontWeight.w700),
                        textWidget(
                            textAlign: TextAlign.center,
                            text:
                            'Game ID:${(lucky12ResultViewModel.gameOnResultList.isNotEmpty ? (lucky12ResultViewModel.gameOnResultList.first.gamesNo! + 1).toString() : '')}',
                            fontSize: 15,
                            fontWeight: FontWeight.w700),
                      ],
                    ),
                    textWidget(
                        textAlign: TextAlign.center,
                        text: 'No tickets added',
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppColors.whiteColor),
                    showSingleContainer
                        ? Container(
                      height: height * 0.1,
                      width: width * 0.55,
                      margin: const EdgeInsets.all(2),
                      child: ListView(
                        shrinkWrap: true,
                        children:
                        digitGroups.asMap().entries.map((entry) {
                          final index = entry.key;
                          final group = entry.value;
                          return Row(
                            mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                mainAxisAlignment:
                                MainAxisAlignment.center,
                                children:
                                List.generate(group.length, (index) {
                                  return Stack(
                                    alignment: Alignment.center,
                                    children: [
                                      Image.asset(
                                        ballList[index % ballList.length],
                                        fit: BoxFit.cover,
                                        height: 25,
                                        width: 25,
                                      ),
                                      textWidget(
                                        text: group[index].toString(),
                                        color: Colors.white,
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ],
                                  );
                                }),
                              ),
                              IconButton(
                                icon: const Icon(Icons.cancel,
                                    color: Colors.white),
                                onPressed: () {
                                  setState(() {
                                    digitGroups.removeAt(index);
                                    if (digitGroups.isEmpty) {
                                      showSingleContainer = false;
                                    }
                                  });
                                },
                              )
                            ],
                          );
                        }).toList(),
                      ),
                    )
                        : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(ballList.length, (index) {
                        return Container(
                          margin: const EdgeInsets.all(2),
                          height: 30,
                          width: 30,
                          decoration: BoxDecoration(
                              image: DecorationImage(
                                  image: AssetImage(ballList[index]))),
                        );
                      }),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: width * 0.15),
                      child: textWidget(
                          textAlign: TextAlign.center,
                          text:
                          'To get started select your numbers to add a ticket and join the huge draw!',
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: AppColors.whiteColor),
                    ),
                    Sizes.spaceH5
                  ],
                ),
              ),
              Sizes.spaceH5,
              SizedBox(
                width: width,
                child: Column(
                  children: [
                    Row(
                      children: List.generate(digits.length, (index) {
                        return Container(
                          width: width * 0.148,
                          margin: const EdgeInsets.all(2),
                          decoration: BoxDecoration(
                              color: Colors.black,
                              borderRadius: BorderRadius.circular(10)),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              IconButton(
                                  onPressed: () {
                                    _incrementDigit(index);
                                  },
                                  icon: const Icon(Icons.add,
                                      color: AppColors.whiteColor)),
                              textWidget(
                                  text: digits[index].toString(),
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white,
                                  fontSize: 20),
                              IconButton(
                                  onPressed: () {
                                    _decrementDigit(index);
                                  },
                                  icon: const Icon(Icons.remove,
                                      color: AppColors.whiteColor)),
                            ],
                          ),
                        );
                      }),
                    ),
                    Sizes.spaceH10,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        AppBtn(
                          onTap: () {
                            setState(() {
                              number = 100000 +
                                  random.nextInt(900000); // generate new number
                              digits = number
                                  .toString()
                                  .split('')
                                  .map(int.parse)
                                  .toList(); // split into digits
                              _updateCalculations();
                            });
                          },
                          width: width * 0.4,
                          border: Border.all(color: Colors.green, width: 2),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                height: height * 0.05,
                                width: width * 0.125,
                                decoration: const BoxDecoration(
                                  color: Colors.green,
                                  borderRadius:
                                  BorderRadius.all(Radius.circular(30)),
                                ),
                                child: const Icon(Icons.shuffle),
                              ),
                              textWidget(
                                  text: 'Lucky Dip',
                                  color: AppColors.whiteColor,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 15),
                              SizedBox(width: width * 0.01)
                            ],
                          ),
                        ),
                        AppBtn(

                          onTap: int.tryParse(amount.text) == 0
                              ? () {
                            Utils.flushBarErrorMessage(
                                'Please fill valid amount', context);
                          }
                              : () {
                            setState(() {
                              displayedDigits = digits.join('');
                              digitGroups.add(List.from(digits));
                              showSingleContainer = true;
                            });
                          },
                          width: width * 0.4,

                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                height: height * 0.05,
                                width: width * 0.125,
                                decoration: const BoxDecoration(
                                  color: AppColors.contLightColor,
                                  borderRadius:
                                  BorderRadius.all(Radius.circular(30)),
                                ),
                                child: const Icon(
                                    Icons.airplane_ticket_outlined,
                                    color: AppColors.whiteColor),
                              ),
                              textWidget(
                                  textAlign: TextAlign.center,
                                  text: 'Add ticket',
                                  color: AppColors.whiteColor,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 15),
                              SizedBox(width: width * 0.01)
                            ],
                          ),
                        )
                      ],
                    )
                  ],
                ),
              ),
              Sizes.spaceH5,
              Row(
                children: [
                  textWidget(
                      text: 'Please Select Your Amount',
                      color: Colors.white,
                      fontSize: 15),
                  const Spacer(),
                  Padding(
                    padding: const EdgeInsets.all(5.0),
                    child: InkWell(
                        onTap: decrement,
                        child: Image(
                          image: const AssetImage(
                            AviatorAssets.aviatorMinus,
                          ),
                          height: height * 0.024,
                        )),
                  ),
                  SizedBox(
                    width: width * 0.250,
                    child: TextFormField(
                      controller: amount,
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 18, color: Colors.white),
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(0.0),
                    child: InkWell(
                        onTap: increment,
                        child: Image(
                            image: const AssetImage(AviatorAssets.aviatorPlus),
                            height: height * 0.024)),
                  ),
                ],
              ),
              SizedBox(
                height: height * 0.15,
                width: width * 0.3,
                child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 5,
                      crossAxisSpacing: 10,
                      childAspectRatio: 3.5,
                    ),
                    itemCount: 4,
                    itemBuilder: (context, index) {
                      return InkWell(
                        onTap: () {
                          setState(() {
                            selectedAmount = list[index];
                          });
                          selectAmount(selectedAmount);
                        },
                        child: Container(
                          decoration: const BoxDecoration(
                            color: Color(0xff141516),
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                          ),
                          child: Center(
                            child: Text(
                              ' ${list[index]}',
                              style: const TextStyle(
                                  color: Color(0xff676869),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500),
                            ),
                          ),
                        ),
                      );
                    }),
              ),
              Sizes.spaceH10,
            ],
          ),
        ));
  }
}
