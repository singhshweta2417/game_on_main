class ThirdPartyWalletModel {
  int? status;
  String? walletAddress;
  String? balance;

  ThirdPartyWalletModel({this.status, this.walletAddress, this.balance});

  ThirdPartyWalletModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    walletAddress = json['wallet_address'];
    balance = json['balance'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['wallet_address'] = walletAddress;
    data['balance'] = balance;
    return data;
  }
}
