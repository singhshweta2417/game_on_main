import 'package:flutter/material.dart';
import 'package:game_on/generated/assets.dart';
import 'package:game_on/main.dart';
import 'package:game_on/res/aap_colors.dart';
import 'package:game_on/view/home/casino/seven_up_down_new/view_model/seven_up_down_game_history_view_model.dart';
import 'package:provider/provider.dart';

class SevenUpDownGameHistoryScreen extends StatefulWidget {
  const SevenUpDownGameHistoryScreen({super.key});

  @override
  SevenUpDownGameHistoryScreenState createState() =>
      SevenUpDownGameHistoryScreenState();
}

class SevenUpDownGameHistoryScreenState
    extends State<SevenUpDownGameHistoryScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final gameHistory =
          Provider.of<SevenUpDownGameHistoryViewModel>(context, listen: false);
      gameHistory.sevenUpDownGameHistoryApi(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Material(
        color: Colors.transparent,
        child: Align(
          alignment: Alignment.center,
          child: Container(
            height: height * 0.6,
            width: width * 0.99,
            decoration: const BoxDecoration(
                image: DecorationImage(
                    image: AssetImage(Assets.sevenUpDownNewBgPicture1),
                    fit: BoxFit.fill)),
            child: Consumer<SevenUpDownGameHistoryViewModel>(
                builder: (context, jgh, child) {
              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 2.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const SizedBox(
                          height: 20,
                          width: 40,
                        ),
                        const Text(
                          'MY HISTORY',
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w900,
                              color: Colors.white),
                        ),
                        InkWell(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: const SizedBox(
                            height: 20,
                            width: 60,
                            //  color: Colors.grey,
                            child: Center(
                                child: Icon(
                              Icons.close,
                              size: 25,
                              color: Colors.white,
                              weight: 40,
                            )),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 12.0),
                      child: jgh.sevenUpDownGameHistoryModel != null &&
                              jgh.sevenUpDownGameHistoryModel!.data!.isNotEmpty
                          ? ListView.builder(
                              itemCount:
                                  jgh.sevenUpDownGameHistoryModel?.data!.length,
                              physics: const BouncingScrollPhysics(),
                              itemBuilder: (context, index) {
                                final data =
                                    jgh.sevenUpDownGameHistoryModel!.data;
                                return Padding(
                                  padding: EdgeInsets.only(
                                      top: height * 0.035, left: 8, right: 8),
                                  child: Container(
                                    decoration: BoxDecoration(
                                        border: Border.all(
                                            color: AppColors.textColor4),
                                        color: Colors.black.withOpacity(0.8),
                                        borderRadius:
                                            BorderRadius.circular(10)),
                                    height: height * 0.16,
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 8.0),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              const Text(
                                                'Status',
                                                style: TextStyle(
                                                  color: AppColors.textColor1,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              Text(
                                                data![index].status == 0
                                                    ? 'Pending'
                                                    : data[index].status == 1
                                                        ? 'Win'
                                                        : 'Loss',
                                                style: TextStyle(
                                                  color: data[index].status == 0
                                                      ? Colors.blue
                                                      : data[index].status == 1
                                                          ? Colors.green
                                                          : Colors.red,
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 8.0),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              const Text(
                                                'Game S.no',
                                                style: TextStyle(
                                                  color: AppColors.textColor1,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              Text(
                                                data[index].gamesNo.toString(),
                                                style: const TextStyle(
                                                  color: AppColors.textColor1,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 8.0),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              const Text(
                                                'Bet Amount',
                                                style: TextStyle(
                                                  color: AppColors.textColor1,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              Text(
                                                '₹ ${data[index].amount}',
                                                style: const TextStyle(
                                                  color: AppColors.textColor2,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 8.0),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              const Text(
                                                'Win Amount',
                                                style: TextStyle(
                                                  color: AppColors.textColor1,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              Row(
                                                children: [
                                                  Image(
                                                      image: const AssetImage(
                                                          Assets.imagesBitCoin),
                                                      height: height * 0.015,
                                                      width: width * 0.015),
                                                  Text(
                                                    '${data[index].winAmount}',
                                                    style: const TextStyle(
                                                      color:
                                                          AppColors.textColor2,
                                                      fontSize: 12,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 8.0),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              const Text(
                                                'Bet Card',
                                                style: TextStyle(
                                                  color: AppColors.textColor1,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              Text(
                                                data[index]
                                                    .virtualGameName!
                                                    .toUpperCase(),
                                                style: const TextStyle(
                                                  color: AppColors.textColor2,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            )
                          : SizedBox(),
                    ),
                  ),
                ],
              );
            }),
          ),
        ));
  }
}
