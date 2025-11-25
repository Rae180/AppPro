
class ComplaintTypes {
    List<ComplaintTypes1>? complaintTypes;

    ComplaintTypes({this.complaintTypes});

    ComplaintTypes.fromJson(Map<String, dynamic> json) {
        complaintTypes = json["complaint_types"] == null ? null : (json["complaint_types"] as List).map((e) => ComplaintTypes1.fromJson(e)).toList();
    }

    Map<String, dynamic> toJson() {
        final Map<String, dynamic> _data = <String, dynamic>{};
        if(complaintTypes != null) {
            _data["complaint_types"] = complaintTypes?.map((e) => e.toJson()).toList();
        }
        return _data;
    }
}

class ComplaintTypes1 {
    int? id;
    String? nameAr;
    String? code;
    String? relatedDepartment;
    dynamic createdAt;
    dynamic updatedAt;

    ComplaintTypes1({this.id, this.nameAr, this.code, this.relatedDepartment, this.createdAt, this.updatedAt});

    ComplaintTypes1.fromJson(Map<String, dynamic> json) {
        id = json["id"];
        nameAr = json["name_ar"];
        code = json["code"];
        relatedDepartment = json["related_department"];
        createdAt = json["created_at"];
        updatedAt = json["updated_at"];
    }

    Map<String, dynamic> toJson() {
        final Map<String, dynamic> _data = <String, dynamic>{};
        _data["id"] = id;
        _data["name_ar"] = nameAr;
        _data["code"] = code;
        _data["related_department"] = relatedDepartment;
        _data["created_at"] = createdAt;
        _data["updated_at"] = updatedAt;
        return _data;
    }
}