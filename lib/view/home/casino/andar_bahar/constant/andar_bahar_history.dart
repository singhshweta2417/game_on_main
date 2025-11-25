import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:game_on/generated/assets.dart';
import 'package:game_on/main.dart';
import 'package:game_on/model/betting_history_model.dart';
import 'package:game_on/model/user_model.dart';
import 'package:game_on/res/aap_colors.dart';
import 'package:game_on/res/components/app_bar.dart';
import 'package:game_on/res/view_model/user_view_model.dart';
import 'package:http/http.dart' as http;

import '../../../../../res/api_urls.dart';
import '../../../lottery/trx/res/no_data_found.dart';

class AndarBaharHistory extends StatefulWidget {
  final String gameid;
  const AndarBaharHistory({
    super.key,
    required this.gameid,
  });

  @override
  State<AndarBaharHistory> createState() => _AndarBaharHistoryState();
}

class _AndarBaharHistoryState extends State<AndarBaharHistory> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    gameHistory();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.brownTextPrimary,
      appBar: GradientAppBar(
          leading: GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: const Icon(
                Icons.arrow_back_ios_new_sharp,
                color: Colors.white,
              )),
          centerTitle: true,
          title: const Text(
            "Game History",
            style: TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 15,
              color: AppColors.whiteColor,
            ),
          ),
          gradient: AppColors.loginSecondaryGrad),
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(Assets.imagesAppBg),
            fit: BoxFit.fill,
          ),
        ),
        child: ListView(
          shrinkWrap: true,
          children: [
            responseStatusCode == 400
                ? const NotFoundData()
                : itemsDataHistory.isEmpty
                    ? const Center(child: CircularProgressIndicator())
                    : ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        physics: const ScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: itemsDataHistory.length,
                        itemBuilder: (context, index) {

                          if (itemsDataHistory[index].number == "1") {
                          } else if (itemsDataHistory[index].number == "2") {
                          } else {
                          }

                          return ExpansionTile(
                            title: Text(
                              itemsDataHistory[index].gamesno.toString(),
                              style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white),
                            ),
                            subtitle: Text(
                                itemsDataHistory[index].createdAt.toString(),
                                style: const TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.grey)),
                            trailing: SizedBox(
                              width: width * 0.25,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Container(
                                    height: height * 0.042,
                                    width: width * 0.2,
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(
                                            color: itemsDataHistory[index]
                                                        .status ==
                                                    0
                                                ? Colors.orange
                                                : itemsDataHistory[index]
                                                            .status ==
                                                        2
                                                    ? Colors.red
                                                    : Colors.green)),
                                    child: Center(
                                      child: Text(
                                        itemsDataHistory[index].status == 2
                                            ? 'Failed'
                                            : itemsDataHistory[index].status ==
                                                    0
                                                ? 'Pending'
                                                : 'Succeed',
                                        style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w700,
                                            color: itemsDataHistory[index]
                                                        .status ==
                                                    0
                                                ? Colors.orange
                                                : itemsDataHistory[index]
                                                            .status ==
                                                        2
                                                    ? Colors.red
                                                    : Colors.green),
                                      ),
                                    ),
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset(
                                        Assets.imagesBitCoin,
                                        height: height * 0.02,
                                        width: height * 0.02,
                                      ),
                                      Text(
                                        itemsDataHistory[index].status == 0
                                            ? '--'
                                            : itemsDataHistory[index].status ==
                                                    2
                                                ? '- ${itemsDataHistory[index].amount.toStringAsFixed(2)}'
                                                : '+ ${itemsDataHistory[index].winAmount.toStringAsFixed(2)}',
                                        style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w700,
                                            color: itemsDataHistory[index]
                                                        .status ==
                                                    0
                                                ? Colors.orange
                                                : itemsDataHistory[index]
                                                            .status ==
                                                        2
                                                    ? Colors.red
                                                    : Colors.green),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16.0),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const SizedBox(
                                      height: 15,
                                    ),
                                    const Align(
                                        alignment: Alignment.topLeft,
                                        child: Text(
                                          'Details',
                                          style: TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.w900,
                                              color: Colors.white),
                                        )),
                                    const SizedBox(height: 8.0),
                                    Container(
                                      height: height * 0.08,
                                      width: width,
                                      decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          color: AppColors.firstColor),
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            const Text(
                                              'order number',
                                              style: TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w700,
                                                  color: Colors.white),
                                            ),
                                            const SizedBox(height: 4.0),
                                            Text(
                                              itemsDataHistory[index]
                                                  .orderId
                                                  .toString(),
                                              style: const TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w700,
                                                  color: Colors.white),
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                    historyDetails(
                                        '',
                                        'Period',
                                        itemsDataHistory[index]
                                            .gamesno
                                            .toString(),
                                        Colors.white),
                                    historyDetails(
                                        '',
                                        'Purchase amount',
                                        itemsDataHistory[index]
                                            .amount
                                            .toString(),
                                        Colors.white),
                                    historyDetails(
                                        '',
                                        'Amount after tax',
                                        itemsDataHistory[index]
                                            .tradeAmount
                                            .toString(),
                                        Colors.red),
                                    historyDetails(
                                        '',
                                        'Tax',
                                        itemsDataHistory[index]
                                            .commission
                                            .toString(),
                                        Colors.white),
                                    historyWinDetails(
                                        'Result',
                                        itemsDataHistory[index].winNumber ==
                                                null
                                            ? '--'
                                            : '${itemsDataHistory[index].winNumber}, ',
                                        itemsDataHistory[index].winNumber == 1
                                            ? "Dragon"
                                            : itemsDataHistory[index]
                                                        .winNumber ==
                                                    2
                                                ? "Tiger"
                                                : "Tie",
                                        Colors.white,
                                        itemsDataHistory[index].winNumber == 1
                                            ? const Color(0xff56d5e5)
                                            : itemsDataHistory[index]
                                                        .winNumber ==
                                                    2
                                                ? Colors.red
                                                : Colors.green),
                                    historyDetails(
                                        'Select',
                                        '',
                                        itemsDataHistory[index].number == "1"
                                            ? 'Dragon'
                                            : itemsDataHistory[index].number ==
                                                    "2"
                                                ? 'Tiger'
                                                : "Tie",
                                        Colors.white),
                                    historyDetails(
                                        'Status',
                                        '',
                                        itemsDataHistory[index].status == 0
                                            ? 'Unpaid'
                                            : itemsDataHistory[index].status ==
                                                    2
                                                ? 'Failed'
                                                : 'Succeed',
                                        itemsDataHistory[index].status == 0
                                            ? Colors.white
                                            : itemsDataHistory[index].status ==
                                                    2
                                                ? Colors.red
                                                : Colors.green),
                                    historyDetails(
                                        'Win/Loss',
                                        Assets.assetsSevenUpDownNewLoading7,
                                        itemsDataHistory[index].status == 0
                                            ? '--'
                                            : '${itemsDataHistory[index].winAmount.toStringAsFixed(2)}',
                                        itemsDataHistory[index].status == 0
                                            ? Colors.white
                                            : itemsDataHistory[index].status ==
                                                    2
                                                ? Colors.red
                                                : Colors.green),
                                    historyDetails(
                                        'Order time',
                                        '',
                                        itemsDataHistory[index]
                                            .createdAt
                                            .toString(),
                                        Colors.white),
                                  ],
                                ),
                              ),
                            ],
                          );
                        },
                      ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: limitResult == 0
                      ? () {}
                      : () {
                          setState(() {
                            pageNumber--;
                            limitResult = limitResult - 10;
                            offsetResult = offsetResult - 10;
                          });
                          setState(() {});
                          gameHistory();
                        },
                  child: Container(
                    height: height * 0.06,
                    width: width * 0.10,
                    decoration: BoxDecoration(
                      gradient: AppColors.loginSecondaryGrad,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.navigate_before,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Text(
                  '$pageNumber/${itemsDataHistory.length}',
                  maxLines: 1,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.whiteColor,
                  ),
                ),
                const SizedBox(width: 16),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      limitResult = limitResult + 10;
                      offsetResult = offsetResult + 10;
                      pageNumber++;
                    });
                    setState(() {});
                    gameHistory();
                  },
                  child: Container(
                    height: height * 0.06,
                    width: width * 0.10,
                    decoration: BoxDecoration(
                      gradient: AppColors.loginSecondaryGrad,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.navigate_next, color: Colors.white),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  int limitResult = 0;
  int pageNumber = 1;
  historyDetails(String? image, String title, String subtitle, Color subColor) {
    return Column(
      children: [
        const SizedBox(height: 8.0),
        Container(
          height: height * 0.05,
          width: width,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: AppColors.firstColor),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Image (with null check)
                if (image != null && image.isNotEmpty)
                  Image.asset(
                    image,
                    height: height * 0.025,
                    width: width * 0.05,
                    fit: BoxFit.contain,
                  )
                else
                  const SizedBox(),
                Text(
                  title,
                  style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Colors.white),
                ),
                Text(
                  subtitle,
                  style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: subColor),
                )
              ],
            ),
          ),
        ),
      ],
    );
  }

  historyWinDetails(String title, String subtitle, String subtitle1,
      Color subColor, Color subColor1) {
    return Column(
      children: [
        const SizedBox(height: 8.0),
        Container(
          height: height * 0.05,
          width: width,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: AppColors.firstColor),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Colors.white),
                ),
                Row(
                  children: [
                    Text(
                      subtitle,
                      style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: subColor),
                    ),
                    Text(
                      subtitle1,
                      style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: subColor1),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ],
    );
  }

  int offsetResult = 0;

  int? responseStatusCode;
  List<BettingHistoryModel> itemsDataHistory = [];
  Future<void> gameHistory() async {
    try {
      UserViewModel userProvider = UserViewModel();
      UserModel user = await userProvider.getUser();
      String userId = user.id.toString();
      final response = await http.post(
        Uri.parse(ApiUrl.gameHistory),
        headers: <String, String>{
          "Content-Type": "application/json; charset=UTF-8",
        },
        body: jsonEncode(<String, String>{
          "game_id": widget.gameid.toString(),
          "userid": userId,
          "limit": "10",
          // "offset": offset // Uncomment if offset is required
        }),
      );

      // Handle the response
      setState(() {
        responseStatusCode = response.statusCode;
      });

      if (response.statusCode == 200) {
        // Parse the response data
        final List<dynamic> responseData = json.decode(response.body)['data'];
        setState(() {
          itemsDataHistory = responseData
              .map((item) => BettingHistoryModel.fromJson(item))
              .toList();
        });

        if (kDebugMode) {
          print('Response Data: $responseData');
          print('API URL: ${ApiUrl.gameHistory}');
          print('Request successful.');
        }
      } else if (response.statusCode == 400) {
        // Handle specific client error
        if (kDebugMode) {
          print('Error 400: Bad Request.');
        }
      } else {
        // Handle other response errors
        setState(() {
          itemsDataHistory = [];
        });
        if (kDebugMode) {
          print('Error ${response.statusCode}: ${response.reasonPhrase}');
        }
      }
    } catch (e) {
      // Handle unexpected errors
      setState(() {
        itemsDataHistory = [];
      });
      if (kDebugMode) {
        print('Exception occurred: $e');
      }
    }
  }
}
