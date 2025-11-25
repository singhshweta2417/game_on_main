import 'package:flutter/cupertino.dart';
import 'package:game_on/view/home/rummy/teen_patti/user_interface/components/game_history_data_view.dart';
import 'package:game_on/view/home/rummy/teen_patti/view_model/result_teen_patti.dart';
import 'package:game_on/view/home/rummy/teen_patti/view_model/service/game_services.dart';
import 'package:provider/provider.dart';
import '../../../../../../material_imports.dart';

class SummaryScreenActivity extends StatefulWidget {
  final Map<String, dynamic> gameData;
  final String? roomCode;
  const SummaryScreenActivity(
      {super.key, required this.gameData, this.roomCode});

  @override
  State<SummaryScreenActivity> createState() => _SummaryScreenActivityState();
}

class _SummaryScreenActivityState extends State<SummaryScreenActivity> {
  @override
  void initState() {
    Provider.of<TeenPattiGameController>(context, listen: false)
        .stopListeningToGame();

    final winnerId = widget.gameData['winnerId'];

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ResultTeenPattiViewModel>(context, listen: false)
          .teenPattiApi(winnerId, widget.gameData, widget.roomCode, context);
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      floatingActionButton: FloatingActionButton(
        heroTag: 'game_screen',
          backgroundColor: Colors.grey,
          onPressed: () {
            // final winnerId = widget.gameData['winnerId'];
            // print("Okay ${widget.gameData['game_specification']}");
            // Provider.of<ResultTeenPattiViewModel>(context, listen: false)
            //     .teenPattiApi(winnerId, widget.gameData['game_specification'], widget.roomCode, context);
            Provider.of<TeenPattiGameController>(context, listen: false)
                .leaveTable(context);
          },
          child: const Icon(CupertinoIcons.home)),
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const CText('Game summary!'),
        bottom: PreferredSize(
            preferredSize: const Size.fromHeight(kToolbarHeight * 1.5),
            child: ContBox(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      if (widget.roomCode != null)
                        CText(
                          "Room code: ${widget.roomCode}",
                          size: Sizes.fontSize10,
                        ),
                      CText(
                        "Table type: ${widget.gameData['game_specification']['table_type']} player",
                        size: Sizes.fontSize10,
                      ),
                    ],
                  ),
                  Sizes.spaceH20,
                  ContBox(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CText(
                          width: Sizes.screenWidth / 5,
                          "Player name",
                          color: Colors.grey,
                          size: Sizes.fontSize12,
                        ),
                        CText(
                          width: Sizes.screenWidth / 5,
                          "Player cards",
                          color: Colors.grey,
                          size: Sizes.fontSize12,
                        ),
                        CText(
                          width: Sizes.screenWidth / 3,
                          "Description",
                          color: Colors.grey,
                          size: Sizes.fontSize12,
                        ),
                        CText(
                          width: Sizes.screenWidth / 7,
                          "Status",
                          color: Colors.grey,
                          size: Sizes.fontSize12,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            )),
      ),
      body: GameHistoryDataViewList(
        players: widget.gameData['players'],
      ),
    );
  }
}
