import 'package:flutter/material.dart';
import 'package:game_on/generated/assets.dart';
import 'package:game_on/main.dart';
import 'package:game_on/view/home/rummy/spin_to_win/controller/spin_controller.dart';
import 'package:game_on/view/home/rummy/spin_to_win/view_model/spin_history_view_model.dart';
import 'package:provider/provider.dart';

class InfoSpinDialog extends StatefulWidget {
  const InfoSpinDialog({
    super.key,
  });

  @override
  State<InfoSpinDialog> createState() => _InfoSpinDialogState();
}

class _InfoSpinDialogState extends State<InfoSpinDialog> {
  bool selectedBtn = true;
  @override
  void initState() {
    final spinHistoryViewModel =
        Provider.of<SpinHistoryViewModel>(context, listen: false);
    spinHistoryViewModel.spinHistoryApi(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<SpinController>(builder: (context, stc, child) {
      return Stack(
        children: [
          Dialog(
            backgroundColor: Colors.transparent,
            child: Container(
              margin: EdgeInsets.symmetric(vertical: height * 0.07),
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(Assets.spinRuleBg),
                  fit: BoxFit.fill,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedBtn = true;
                          });
                        },
                        child: Container(
                          height: height * 0.055,
                          width: width * 0.15,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              border: Border.all(
                                  width: 2, color: const Color(0xffc89539)),
                              color: selectedBtn
                                  ? const Color(0xffb33a39)
                                  : const Color(0xff614532)),
                          child: const Text(
                            'RULES',
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Color(0xfffffbfb),
                                fontSize: 15),
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedBtn = false;
                          });
                        },
                        child: Container(
                          height: height * 0.055,
                          width: width * 0.35,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              border: Border.all(
                                  width: 2, color: const Color(0xffc89539)),
                              color: !selectedBtn
                                  ? const Color(0xffb33a39)
                                  : const Color(0xff614532)),
                          child: const Text(
                            'GAME HISTORY',
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Color(0xffd9c1a4),
                                fontSize: 15),
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          if (stc.isDialogOpen) {
                            stc.setIsDialogOpen(false);
                            Navigator.pop(context);
                          }
                        },
                        child: Container(
                          height: height * 0.08,
                          width: width * 0.08,
                          alignment: Alignment.centerLeft,
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(Assets.spinCancelSpinBg),
                            ),
                            shape: BoxShape.circle,
                          ),
                        ),
                      )
                    ],
                  ),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: width * 0.015, vertical: height * 0.02),
                      child: selectedBtn
                          ? const SpinToWinRules()
                          : const SpinToWinHistory(),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    });
  }
}

class SpinToWinRules extends StatelessWidget {
  const SpinToWinRules({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      shrinkWrap: true,
      children: [
        const Text(
          'Game Play',
          style: TextStyle(
              color: Color(0xff342b1d),
              fontWeight: FontWeight.bold,
              fontSize: 20),
        ),
        SizedBox(
          height: height * 0.02,
        ),
        const Text(
          'Spin2win pro timer is a very simple game with one wheel rotating in clockwise direction.',
          style: TextStyle(
              color: Color(0xff342b1d),
              fontWeight: FontWeight.bold,
              fontSize: 12),
        ),
        SizedBox(
          height: height * 0.04,
        ),
        const Text(
          'The Wheel has numbers 0-9 randomly placed at intervals. Wheels come to halt and the result is \ndisplayed and payout is calculated.',
          style: TextStyle(
              color: Color(0xff342b1d),
              fontWeight: FontWeight.bold,
              fontSize: 12),
        ),
        SizedBox(
          height: height * 0.01,
        ),
        Container(
          height: height * 0.25,
          width: width * 0.55,
          decoration: const BoxDecoration(
            image: DecorationImage(
                image: AssetImage(Assets.spinRuleWheelBg), fit: BoxFit.fill),
          ),
        ),
        const Text(
          'Singles play can be placed between 0-9',
          style: TextStyle(
              color: Color(0xff342b1d),
              fontWeight: FontWeight.bold,
              fontSize: 12),
        ),
        const Text(
          'Play Limit',
          style: TextStyle(
              color: Color(0xff342b1d),
              fontWeight: FontWeight.bold,
              fontSize: 20),
        ),
        SizedBox(
          width: width * 0.7,
          child: Table(
            border: TableBorder.all(color: const Color(0xff9b5f17)),
            columnWidths: {
              0: FixedColumnWidth(width * 0.1), // Adjust the width as needed
              1: FixedColumnWidth(width * 0.13),
              2: FixedColumnWidth(width * 0.0005), // Adjust the width as needed
            },
            children: [
              TableRow(children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 3),
                  child: Text(
                    'Play',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: const Color(0xff322c14),
                        fontSize: width * 0.018,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'roboto_lite'),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 3),
                  child: Text('Minimum Play',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: const Color(0xff322c14),
                          fontSize: width * 0.018,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'roboto_lite')),
                ),
                Text('Maximum Play',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: const Color(0xff322c14),
                        fontSize: width * 0.018,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'roboto_lite')),
              ]),
              tableData('Singles Play', '5', '100000', context),
            ],
          ),
        ),
        const Text(
          'Game Play',
          style: TextStyle(
              color: Color(0xff342b1d),
              fontWeight: FontWeight.bold,
              fontSize: 20),
        ),
        SizedBox(
          height: height * 0.02,
        ),
        SizedBox(
          width: width * 0.7,
          child: Table(
            border: TableBorder.all(color: const Color(0xff9b5f17)),
            columnWidths: {
              0: FixedColumnWidth(width * 0.1), // Adjust the width as needed
              1: FixedColumnWidth(width * 0.13),
              // Adjust the width as needed
            },
            children: [
              TableRow(children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 3),
                  child: Text(
                    'Type',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: const Color(0xff322c14),
                        fontSize: width * 0.018,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'roboto_lite'),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 3),
                  child: Text('Payout',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: const Color(0xff322c14),
                          fontSize: width * 0.018,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'roboto_lite')),
                ),
              ]),
              tableDataTwo(
                  'Play 10 chips on a single number and if that number appears once then the player gets.',
                  '90',
                  context),
              tableDataTwo(
                  'Play 10 chips on a single number and if that number appears once with 2X multiplier then the player gets.',
                  '180',
                  context),
              tableDataTwo(
                  'Play 10 chips on a single number and if that number appears once with 3X multiplier then the player gets.',
                  '270',
                  context),
            ],
          ),
        ),
      ],
    );
  }

  TableRow tableData(String value, String wheel, String payout, context) {
    return TableRow(children: [
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 3),
        child: Text(value,
            textAlign: TextAlign.center,
            style: TextStyle(
                color: const Color(0xff322c14),
                fontSize: width * 0.017,
                fontFamily: 'roboto_lite')),
      ),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 3),
        child: Text(wheel,
            textAlign: TextAlign.center,
            style: TextStyle(
                color: const Color(0xff322c14),
                fontSize: width * 0.017,
                fontFamily: 'roboto_lite')),
      ),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 3),
        child: Text(payout,
            textAlign: TextAlign.center,
            style: TextStyle(
                color: const Color(0xff322c14),
                fontSize: width * 0.017,
                fontFamily: 'roboto_lite')),
      ),
    ]);
  }

  TableRow tableDataTwo(String value, String wheel, context) {
    return TableRow(children: [
      Padding(
        padding: const EdgeInsets.all(5.0),
        child: Text(value,
            textAlign: TextAlign.start,
            style: TextStyle(
                color: const Color(0xff322c14),
                fontSize: width * 0.017,
                fontFamily: 'roboto_lite')),
      ),
      Padding(
        padding: const EdgeInsets.all(5.0),
        child: Text(wheel,
            textAlign: TextAlign.center,
            style: TextStyle(
                color: const Color(0xff322c14),
                fontSize: width * 0.017,
                fontFamily: 'roboto_lite')),
      ),
    ]);
  }
}

class SpinToWinHistory extends StatelessWidget {
  const SpinToWinHistory({super.key});

  @override
  Widget build(BuildContext context) {
    final spinHistoryViewModel = Provider.of<SpinHistoryViewModel>(context);
    return Column(
      children: [
        Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: List.generate(
              spinHistoryViewModel.spinHistoryModel!.data!.length + 1, (index) {
            if (index == 0) {
              return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    commonWidget('SR.NO', width * 0.7),
                    commonWidget('GAME REF NO', width * 1.5),
                    commonWidget('PLAY', width * 0.6),
                    commonWidget('WIN', width * 0.5),
                  ]);
            }
            final resData =
                spinHistoryViewModel.spinHistoryModel!.data![index - 1];
            return Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  commonWidget(index.toString(), height * 0.2, fotSize: 12),
                  commonWidget('${resData.periodNo}', width * 1.7, fotSize: 12),
                  commonWidget('${resData.amount}', height * 0.2, fotSize: 12),
                  commonWidget('${resData.winAmount}', height * 0.2,
                      fotSize: 12),
                ]); // Replace with your actual widget
          }),
        ),
        const Divider(color: Colors.black),
        const Text(
          'TOTAL',
          style: TextStyle(
              fontFamily: 'roboto_bl',
              fontSize: 20,
              fontWeight: FontWeight.w700),
        )
      ],
    );
  }

  Widget commonWidget(String title, double width, {double? fotSize}) {
    return Container(
        margin: EdgeInsets.symmetric(vertical: height * 0.005),
        alignment: Alignment.center,
        width: width * 0.2,
        child: Text(
          title,
          style: TextStyle(
              fontFamily: fotSize == null ? 'roboto_bl' : 'roboto',
              fontSize: fotSize ?? 15,
              fontWeight: fotSize != null ? FontWeight.w600 : null),
        ));
  }
}
