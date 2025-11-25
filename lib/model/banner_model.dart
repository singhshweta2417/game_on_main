class BannerModel {
  String? message;
  int? status;
  List<Data>? data;

  BannerModel({this.message, this.status, this.data});

  BannerModel.fromJson(Map<String, dynamic> json) {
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
  String? name;
  String? image;
  String? activityImage;

  Data({this.name, this.image, this.activityImage});

  Data.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    image = json['image'];
    activityImage = json['activity_image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['image'] = image;
    data['activity_image'] = activityImage;
    return data;
  }
}
