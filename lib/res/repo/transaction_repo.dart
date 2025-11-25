import 'package:flutter/foundation.dart';
import 'package:game_on/helper/network/base_api_services.dart';
import 'package:game_on/helper/network/network_api_services.dart';
import 'package:game_on/model/transaction_type_model.dart';
import 'package:game_on/res/api_urls.dart';

class TransactionRepository {
  final BaseApiServices _apiServices = NetworkApiServices();

  Future<TransactionTypeModel> transactionApi() async {
    try {
      dynamic response = await _apiServices
          .getGetApiResponse(ApiUrl.allTransactionType);
      return TransactionTypeModel.fromJson(response);
    } catch (e) {
      if (kDebugMode) {
        print('Error occurred during transactionApi: $e');
      }
      rethrow;
    }
  }
}
