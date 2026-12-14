class NoteModel {
  const NoteModel({
    required this.title,
    required this.description,
    required this.updatedAt,
    this.id,
  });

  factory NoteModel.fromMap(Map<String, dynamic> map) {
    return NoteModel(
      id: map['id'] as int?,
      title: map['title'] as String,
      description: map['description'] as String,
      updatedAt: map['updated_at'] as String,
    );
  }

  final int? id;
  final String title;
  final String description;
  final String updatedAt;

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      'title': title,
      'description': description,
      'updated_at': updatedAt,
    };
  }
}

