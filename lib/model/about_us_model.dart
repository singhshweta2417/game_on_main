class ServiceCenterModel {
  String? message;
  int? status;
  Data? data;

  ServiceCenterModel({this.message, this.status, this.data});

  ServiceCenterModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> result = <String, dynamic>{};
    result['message'] = message;
    result['status'] = status;
    if (data != null) {
      result['data'] = data!.toJson();
    }
    return result;
  }
}

class Data {
  String? name;
  String? description;

  Data({this.name, this.description});

  Data.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    description = json['description'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> result = <String, dynamic>{};
    result['name'] = name;
    result['description'] = description;
    return result;
  }
}
