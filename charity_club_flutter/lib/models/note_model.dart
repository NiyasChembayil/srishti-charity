class NoteModel {
  final int id;
  final int house;
  final String text;
  final String createdByPhone;
  final String createdAt;

  NoteModel({
    required this.id,
    required this.house,
    required this.text,
    required this.createdByPhone,
    required this.createdAt,
  });

  factory NoteModel.fromJson(Map<String, dynamic> json) => NoteModel(
        id: json['id'],
        house: json['house'],
        text: json['text'],
        createdByPhone: json['created_by_phone'] ?? '',
        createdAt: json['created_at'],
      );
}
