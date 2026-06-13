class AddressModel {
  double addressId;
  double distno;
  String name;
  String address;
  String city;
  String mobile;
  String email;
  String pincode;
  int stateCode;
  String stateName;
  int distCode;
  dynamic distName;

  AddressModel({
    this.addressId = 0.0,
    this.distno = 0.0,
    this.name = "",
    this.address = "",
    this.city = "",
    this.mobile = "",
    this.email = "",
    this.pincode = "",
    this.stateCode = 0,
    this.stateName = "",
    this.distCode = 0,
    this.distName,
  });

  factory AddressModel.fromJson(Map<String, dynamic> json) => AddressModel(
        addressId: json["address_id"],
        distno: json["distno"],
        name: json["name"],
        address: json["address"],
        city: json["city"],
        mobile: json["mobile"],
        email: json["email"],
        pincode: json["pincode"],
        stateCode: json["state_code"],
        stateName: json["state_name"],
        distCode: json["dist_code"],
        distName: json["dist_name"],
      );

  Map<String, dynamic> toJson() => {
        "address_id": addressId,
        "distno": distno,
        "name": name,
        "address": address,
        "city": city,
        "mobile": mobile,
        "email": email,
        "pincode": pincode,
        "state_code": stateCode,
        "state_name": stateName,
        "dist_code": distCode,
        "dist_name": distName,
      };
}
