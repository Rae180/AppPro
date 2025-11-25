
class MyComplaints {
    List<Data>? data;
    int? status;
    String? message;

    MyComplaints({this.data, this.status, this.message});

    MyComplaints.fromJson(Map<String, dynamic> json) {
        data = json["data"] == null ? null : (json["data"] as List).map((e) => Data.fromJson(e)).toList();
        status = json["status"];
        message = json["message"];
    }

    Map<String, dynamic> toJson() {
        final Map<String, dynamic> _data = <String, dynamic>{};
        if(data != null) {
            _data["data"] = data?.map((e) => e.toJson()).toList();
        }
        _data["status"] = status;
        _data["message"] = message;
        return _data;
    }
}

class Data {
    int? id;
    int? userId;
    String? complaintTypeCode;
    String? department;
    String? description;
    String? status;
    String? referenceNumber;
    String? locationAddress;
    String? createdAt;
    String? updatedAt;
    String? latitude;
    String? longitude;

    Data({this.id, this.userId, this.complaintTypeCode, this.department, this.description, this.status, this.referenceNumber, this.locationAddress, this.createdAt, this.updatedAt, this.latitude, this.longitude});

    Data.fromJson(Map<String, dynamic> json) {
        id = json["id"];
        userId = json["user_id"];
        complaintTypeCode = json["complaint_type_code"];
        department = json["department"];
        description = json["description"];
        status = json["status"];
        referenceNumber = json["reference_number"];
        locationAddress = json["location_address"];
        createdAt = json["created_at"];
        updatedAt = json["updated_at"];
        latitude = json["latitude"];
        longitude = json["longitude"];
    }

    Map<String, dynamic> toJson() {
        final Map<String, dynamic> _data = <String, dynamic>{};
        _data["id"] = id;
        _data["user_id"] = userId;
        _data["complaint_type_code"] = complaintTypeCode;
        _data["department"] = department;
        _data["description"] = description;
        _data["status"] = status;
        _data["reference_number"] = referenceNumber;
        _data["location_address"] = locationAddress;
        _data["created_at"] = createdAt;
        _data["updated_at"] = updatedAt;
        _data["latitude"] = latitude;
        _data["longitude"] = longitude;
        return _data;
    }
}