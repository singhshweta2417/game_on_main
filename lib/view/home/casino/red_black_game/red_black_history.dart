import 'package:flutter/material.dart';
import 'package:game_on/generated/assets.dart';
import 'package:game_on/main.dart';
import 'package:game_on/view/home/casino/red_black_game/red_black_viewmodel/rb_game_history_view_model.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../../res/aap_colors.dart';

class RedBlackGameHistoryScreen extends StatefulWidget {
  const RedBlackGameHistoryScreen({super.key});

  @override
  RedBlackGameHistoryScreenState createState() =>
      RedBlackGameHistoryScreenState();
}

class RedBlackGameHistoryScreenState extends State<RedBlackGameHistoryScreen> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final gameHistory =
          Provider.of<RedBlackGameHistoryViewModel>(context, listen: false);
      gameHistory.redBlackGameHistoryApi(context);
    });
    // TODO: implement initState
    super.initState();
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
                    image: AssetImage(Assets.redBlackImgBgPicture1),
                    fit: BoxFit.fill)),
            child: Consumer<RedBlackGameHistoryViewModel>(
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
                      child: jgh.redBlackGameHistoryModel != null &&
                              jgh.redBlackGameHistoryModel!.data!.isNotEmpty && jgh.redBlackGameHistoryModel != []
                          ? ListView.builder(
                              itemCount: jgh.redBlackGameHistoryModel?.data!.length,
                              physics: const BouncingScrollPhysics(),
                              itemBuilder: (context, index) {
                                final data = jgh.redBlackGameHistoryModel?.data?[index];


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
                                                data?.status == 0
                                                    ? 'Pending'
                                                    : data?.status == 1
                                                        ? 'Win'
                                                        : 'Loss',
                                                style: TextStyle(
                                                  color: data?.status ==
                                                          0
                                                      ? Colors.blue
                                                      : data?.status == 1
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
                                                data?.gamesNo
                                                        .toString() ??
                                                    '',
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
                                                '₹${data?.amount}',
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
                                              Text(
                                                '₹${data?.winAmount}',
                                                style: const TextStyle(
                                                  color: AppColors.textColor2,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        // Padding(
                                        //   padding:
                                        //   const EdgeInsets.symmetric(horizontal: 8.0),
                                        //   child: Row(
                                        //     mainAxisAlignment:
                                        //     MainAxisAlignment.spaceBetween,
                                        //     children: [
                                        //       const Text(
                                        //         'Win Number',
                                        //         style: TextStyle(
                                        //           color: AppColors.textColor1,
                                        //           fontSize: 10,
                                        //           fontWeight: FontWeight.bold,
                                        //         ),
                                        //       ),
                                        //       CircleAvatar(
                                        //         radius: height / 55,
                                        //         backgroundImage: AssetImage(data[
                                        //         index]
                                        //             .number ==
                                        //             1
                                        //             ? AppAssets.imageIcDtD
                                        //             : data[index].number == 2
                                        //             ? AppAssets.imageIcDtT
                                        //             : AppAssets.backgroundIcDtTie),
                                        //       ),
                                        //
                                        //     ],
                                        //   ),
                                        // ),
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
                                                data?.virtualGameName ?? '',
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
                                                'Win Card',
                                                style: TextStyle(
                                                  color: AppColors.textColor1,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              Text(
                                              data!.winNumber== null?"0" :data.winNumber.toString(),
                                                style: const TextStyle(
                                                  color: Colors.blue,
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
                                                'Date',
                                                style: TextStyle(
                                                  color: AppColors.textColor1,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              Text(
                                                data != null &&
                                                        data.updatedAt !=
                                                            null
                                                    ? DateFormat("dd/MM/yyyy")
                                                        .format(
                                                        DateTime.parse(
                                                            data
                                                                .updatedAt!),
                                                      )
                                                    : "N/A", // or any fallback
                                                style: const TextStyle(
                                                  color: AppColors.textColor1,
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
