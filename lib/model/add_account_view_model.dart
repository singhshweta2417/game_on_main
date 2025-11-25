class AccountModel {
  String? message;
  int? status;
  List<Data>? data;

  AccountModel({this.message, this.status, this.data});

  AccountModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  int? id;
  String? name;
  String? accountNumber;
  String? branch;
  String? bankName;
  String? ifscCode;
  String? upiId;
  int? status;
  String? createdAt;
  String? updatedAt;
  int? userId;

  Data(
      {this.id,
        this.name,
        this.accountNumber,
        this.branch,
        this.bankName,
        this.ifscCode,
        this.upiId,
        this.status,
        this.createdAt,
        this.updatedAt,
        this.userId});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    accountNumber = json['account_number'];
    branch = json['branch'];
    bankName = json['bank_name'];
    ifscCode = json['ifsc_code'];
    upiId = json['upi_id'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    userId = json['user_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['account_number'] = accountNumber;
    data['branch'] = branch;
    data['bank_name'] = bankName;
    data['ifsc_code'] = ifscCode;
    data['upi_id'] = upiId;
    data['status'] = status;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['user_id'] = userId;
    return data;
  }
}
