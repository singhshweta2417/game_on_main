import 'package:flutter/foundation.dart';
import 'package:game_on/helper/response/api_response.dart';
import 'package:game_on/model/transaction_type_model.dart';
import 'package:game_on/res/repo/transaction_repo.dart';


class TransactionViewModel with ChangeNotifier {
  final _transactionRepo = TransactionRepository();

  ApiResponse<TransactionTypeModel>transactionModel = ApiResponse.loading();
  setTransactionModel(ApiResponse<TransactionTypeModel> response) {
    transactionModel = response;
    notifyListeners();
  }
  Future<void> transactionApi(context) async {
    _transactionRepo.transactionApi().then((value) {
      if (value.status == 200) {
        setTransactionModel(ApiResponse.completed(value));
      } else {
        setTransactionModel(ApiResponse.completed(value));
        if (kDebugMode) {
          print('value');
        }
      }
    }).onError((error, stackTrace) {
      if (kDebugMode) {
        print('error: $error');
      }
    });
  }

}
