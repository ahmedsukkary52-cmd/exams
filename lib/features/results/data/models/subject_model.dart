import 'package:exams/core/storage/hive_type_ids.dart';
import 'package:hive_ce/hive.dart';

part 'subject_model.g.dart';

@HiveType(typeId: HiveTypeIds.subject)
class SubjectModel {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String icon;

  @HiveField(3)
  final DateTime createdAt;

  const SubjectModel({
    required this.id,
    required this.name,
    required this.icon,
    required this.createdAt,
  });

  SubjectModel copyWith({
    String? id,
    String? name,
    String? icon,
    DateTime? createdAt,
  }) {
    return SubjectModel(
      id: id ?? this.id,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
