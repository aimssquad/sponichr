class HomeMenuDataModel {
  int? status;
  int? flag;
  String? message;
  List<Data>? data;

  HomeMenuDataModel({this.status, this.flag, this.message, this.data});

  HomeMenuDataModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    flag = json['flag'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['flag'] = this.flag;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  int? id;
  String? menuName;
  String? identifier;
  String? description;
  String? image;
  String? url;
  String? type;
  String? parentId;
  String? status;
  int? createdBy;
  String? createdAt;
  String? updatedAt;

  Data(
      {this.id,
        this.menuName,
        this.identifier,
        this.description,
        this.image,
        this.url,
        this.type,
        this.parentId,
        this.status,
        this.createdBy,
        this.createdAt,
        this.updatedAt});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    menuName = json['menu_name'];
    identifier = json['identifier'];
    description = json['description'];
    image = json['image'];
    url = json['url'];
    type = json['type'];
    parentId = json['parent_id'];
    status = json['status'];
    createdBy = json['created_by'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['menu_name'] = this.menuName;
    data['identifier'] = this.identifier;
    data['description'] = this.description;
    data['image'] = this.image;
    data['url'] = this.url;
    data['type'] = this.type;
    data['parent_id'] = this.parentId;
    data['status'] = this.status;
    data['created_by'] = this.createdBy;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
