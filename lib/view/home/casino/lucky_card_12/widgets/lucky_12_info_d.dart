import 'package:flutter/material.dart';
import 'package:game_on/generated/assets.dart';
import 'package:game_on/main.dart';
import 'package:game_on/view/home/casino/lucky_card_12/view_model/lucky_12_history_view_model.dart';
import 'package:game_on/view/home/casino/lucky_card_12/widgets/lucky_12_btn.dart';
import 'package:provider/provider.dart';

class Lucky12InfoD extends StatefulWidget {
  const Lucky12InfoD({
    super.key,
  });

  @override
  State<Lucky12InfoD> createState() => _Lucky12InfoDState();
}

class _Lucky12InfoDState extends State<Lucky12InfoD> {
  bool selectedBtn = true;
  @override
  void initState() {
    final lucky12HistoryViewModel =
    Provider.of<Lucky12HistoryViewModel>(context, listen: false);
    lucky12HistoryViewModel.lucky12HistoryApi(context);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        height: height*0.5,
        padding: EdgeInsets.symmetric(vertical: height*0.03),
        decoration:  BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          image: const DecorationImage(
            image: AssetImage(Assets.lucky12InfoBg),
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
                    height: height * 0.05,
                    width: width * 0.25,
                    alignment: Alignment.center,
                    color: const Color(0xff40183a),
                    child: const Text(
                      'GAME HISTORY',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontFamily: 'roboto_bl'),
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
                    height: height * 0.05,
                    width: width * 0.3,
                    alignment: Alignment.center,
                    color: const Color(0xff40183a),
                    child: const Text(
                      'REPORT DETAILS',
                      style: TextStyle(
                          fontFamily: 'roboto_bl',
                          color: Color(0xfffffbfb),
                          fontSize: 10),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Container(
                    height: height * 0.03,
                    width: height * 0.03,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                          image: AssetImage(Assets.lucky12Close),
                          fit: BoxFit.fill),
                    ),
                  ),
                )
              ],
            ),
            SizedBox(height: height*0.01),
            const Expanded(
              child: GameHistory()
              // selectedBtn ? const  : const ReportDetails(),
            ),
          ],
        ),
      ),
    );
  }
}


class GameHistory extends StatefulWidget {
  const GameHistory({super.key});

  @override
  State<GameHistory> createState() => _GameHistoryState();
}

class _GameHistoryState extends State<GameHistory> {

  @override
  Widget build(BuildContext context) {
    final l12hvm = Provider.of<Lucky12HistoryViewModel>(context);
    return Column(
      children: [
        Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              commonWidget('S.No',width*0.45),
              commonWidget('GAME ID', width * 0.8),
              commonWidget('PLAY', width * 0.5),
              commonWidget('WIN', width * 0.5),
            ]),
        Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: l12hvm.lucky12HistoryModel!=null?List.generate(
              l12hvm.lucky12HistoryModel!.data!.length,
                  (index) {
                return l12hvm.lucky12HistoryModel!.data!.isNotEmpty?Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      commonWidget('${index+1}', height * 0.2,
                          fotSize: 12
                      ),
                      commonWidget('${l12hvm.lucky12HistoryModel!.data![index].periodNo}', height * 0.45,
                          fotSize: 12
                      ),
                      commonWidget('${l12hvm.lucky12HistoryModel!.data![index].amount}', height * 0.2,
                          fotSize: 12
                      ),
                      commonWidget('${l12hvm.lucky12HistoryModel!.data![index].winAmount}', height * 0.2,
                          fotSize: 12
                      ),
                    ]):Container();
              }):[],
        ),
      ],
    );
  }

  Widget commonWidget(String title, double width, {double? fotSize}) {
    return Container(
        alignment: Alignment.center,
        width: width*0.2,
        child: Text(
          title,
          style: TextStyle(
              fontFamily: 'roboto',
              fontSize: fotSize ?? 13,
              fontWeight: FontWeight.w600,
              color: Colors.white
          ),
        )
    );
  }

}

class ReportDetails extends StatefulWidget {
  const ReportDetails({super.key});

  @override
  State<ReportDetails> createState() => _ReportDetailsState();
}

class _ReportDetailsState extends State<ReportDetails> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                children: [
                  commonWidget('FROM',width * 0.08),
                  commonWidget('23/9/2024',width * 0.15),
                  Image.asset(Assets.lucky12InfoCallIcon,scale: 1.5)
                ],
              ),
              Row(
                children: [
                  commonWidget('FROM',width * 0.08),
                  commonWidget('23/9/2024',width * 0.15),
                  Image.asset(Assets.lucky12InfoCallIcon,scale: 1.5),
                  Lucky12Btn(
                    title: 'VIEW',
                    fontSize: 10,
                    heights: height*0.03,
                    widths: width*0.1,
                    onTap: () {  },
                  )
                ],
              ),

            ]),
        Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              commonWidget('NAME', width * 0.1),
              commonWidget('PLAY', width * 0.08),
              commonWidget('WIN', width * 0.08),
              commonWidget('CLAIM', width * 0.08),
              commonWidget('UNCLAIMED', width * 0.08),
              commonWidget('END', width *  0.08),
              commonWidget('COMM', width *  0.08),
              commonWidget('NTP', width * 0.08),
            ]),
      ],
    );
  }

  Widget commonWidget(String title, double width, {double? fotSize}) {
    return Container(
        alignment: Alignment.center,
        color: Colors.red,
        width: width,
        child: Text(
          title,
          style: TextStyle(
              fontFamily: 'roboto',
              fontSize: fotSize ?? 10,
              fontWeight: FontWeight.w600,
              color: Colors.white
          ),
        ));
  }
}