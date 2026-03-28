class HouseModel {
  final int id;
  final String houseId;
  final String ownerName;
  final String phone;
  final String address;
  final String? assignedMemberName;
  final double yearlyFee;
  final bool paymentStatus;

  HouseModel({
    required this.id,
    required this.houseId,
    required this.ownerName,
    required this.phone,
    required this.address,
    required this.yearlyFee,
    required this.paymentStatus,
    this.assignedMemberName,
  });

  factory HouseModel.fromJson(Map<String, dynamic> json) => HouseModel(
        id: json['id'],
        houseId: json['house_id'],
        ownerName: json['owner_name'],
        phone: json['phone'],
        address: json['address'],
        assignedMemberName: json['assigned_member_name'],
        yearlyFee: double.parse(json['yearly_fee'].toString()),
        paymentStatus: json['payment_status'] == true,
      );
}
