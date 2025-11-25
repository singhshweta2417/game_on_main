import 'package:flutter/material.dart';
import 'package:game_on/helper/response/status.dart';
import 'package:game_on/main.dart';
import 'package:game_on/res/view_model/transaction_view_model.dart';
import 'package:game_on/res/aap_colors.dart';
import 'package:game_on/res/components/text_widget.dart';
import 'package:provider/provider.dart';

class AllTransactionType extends StatefulWidget {
  final String? selectedId;

  const AllTransactionType({Key? key, required this.selectedId})
      : super(key: key);

  @override
  AllTransactionTypeState createState() => AllTransactionTypeState();
}

class AllTransactionTypeState extends State<AllTransactionType> {
  TransactionViewModel transactionViewModel = TransactionViewModel();
  String? selectedId;

  @override
  void initState() {
    super.initState();
    Provider.of<TransactionViewModel>(context, listen: false)
        .transactionApi(context);
    selectedId = widget.selectedId; // Initialize from the passed-in value
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<TransactionViewModel>(
      create: (BuildContext context) => transactionViewModel,
      child: Consumer<TransactionViewModel>(
        builder: (context, value, _) {
          switch (value.transactionModel.success) {
            case Success.LOADING:
              return Container();
            case Success.ERROR:
              return Container(
                  height: height * 0.3,
                  width: width * 0.6,
                  alignment: Alignment.center,
                  child: textWidget(
                      textAlign: TextAlign.center,
                      text: value.transactionModel.message.toString(),
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey));
            case Success.COMPLETED:
              if (value.transactionModel.data!.data!.isNotEmpty) {
                final transaction = value.transactionModel.data!.data;
                return Container(
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(10),
                      topLeft: Radius.circular(10),
                    ),
                    color: AppColors.darkColor,
                  ),
                  height: MediaQuery.of(context).size.height * 0.6,
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            InkWell(
                              onTap: () {
                                Navigator.pop(context);
                              },
                              child: textWidget(
                                text: 'Cancel',
                                fontWeight: FontWeight.w900,
                                fontSize: 16,
                                color: selectedId == '0'
                                    ? Colors.blue
                                    : AppColors.dividerColor,
                              ),
                            ),
                            textWidget(
                              text: 'Confirm',
                              fontWeight: FontWeight.w900,
                              fontSize: 16,
                              color: AppColors.whiteColor,
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: ListView.builder(
                          itemCount: transaction?.length,
                          itemBuilder: (BuildContext context, int index) {
                            final transactionType = transaction?[index];
                            return InkWell(
                              onTap: () {
                                setState(() {
                                  selectedId = index.toString();
                                });
                              },
                              child: Column(
                                children: [
                                  Center(
                                    child: textWidget(
                                      text: transactionType?.name.toString() ??
                                          '',
                                      fontWeight: FontWeight.w900,
                                      fontSize: 16,
                                      color: selectedId == index.toString()
                                          ? Colors.blue
                                          : AppColors.whiteColor,
                                    ),
                                  ),
                                  SizedBox(
                                    height: MediaQuery.of(context).size.height *
                                        0.02,
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                );
              } else {
                return Container(
                  alignment: Alignment.center,
                  child: textWidget(
                      text: 'No data available',
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey),
                );
              }
            case null:
          }
          return Container();
        },
      ),
    );
  }
}
