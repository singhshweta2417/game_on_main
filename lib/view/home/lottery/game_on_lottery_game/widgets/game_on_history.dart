import 'package:flutter/material.dart';
import 'package:game_on/main.dart';
import 'package:game_on/res/components/app_bar.dart';
import 'package:game_on/view/home/lottery/game_on_lottery_game/view_model/game_history_view_model.dart';
import 'package:provider/provider.dart';
import '../../../../../res/aap_colors.dart';
import '../../../../../res/components/text_widget.dart';

class GameOnHistory extends StatefulWidget {
  const GameOnHistory({super.key});

  @override
  State<GameOnHistory> createState() => _GameOnHistoryState();
}

class _GameOnHistoryState extends State<GameOnHistory> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final gameOnh =
          Provider.of<GameOnHistoryViewModel>(context, listen: false);
      gameOnh.gameOnHistoryApi(context);
    });
  }

  @override
  Widget build(context) {
    final l12hvm = Provider.of<GameOnHistoryViewModel>(context);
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
      ),
      body: Column(
        children: [
          SizedBox(
            height: height * 0.01,
          ),
          Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
            commonWidget('S.No', width * 0.45),
            commonWidget('GAME ID', width * 0.8),
            commonWidget('PLAY', width * 0.5),
            commonWidget('WIN', width * 0.5),
          ]),
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: l12hvm.gameOnHistoryModel != null
                ? List.generate(l12hvm.gameOnHistoryModel!.data!.length,
                    (index) {
                    return l12hvm.gameOnHistoryModel!.data!.isNotEmpty
                        ? Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                                commonWidget('${index + 1}', height * 0.2,
                                    fotSize: 12),
                                commonWidget(
                                    '${l12hvm.gameOnHistoryModel!.data![index].gamesNo}',
                                    height * 0.45,
                                    fotSize: 12),
                                commonWidget(
                                    '${l12hvm.gameOnHistoryModel!.data![index].gameId}',
                                    height * 0.2,
                                    fotSize: 12),
                                commonWidget(
                                    '${l12hvm.gameOnHistoryModel!.data![index].status}',
                                    height * 0.2,
                                    fotSize: 12),
                              ])
                        : Container();
                  })
                : [],
          ),
        ],
      ),
    );
  }

  Widget commonWidget(String title, double width, {double? fotSize}) {
    return Container(
        alignment: Alignment.center,
        width: width * 0.2,
        child: Text(
          title,
          style: TextStyle(
              fontFamily: 'roboto',
              fontSize: fotSize ?? 13,
              fontWeight: FontWeight.w600,
              color: Colors.white),
        ));
  }
}
