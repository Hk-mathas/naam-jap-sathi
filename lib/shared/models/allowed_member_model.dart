import 'package:cloud_firestore/cloud_firestore.dart';

class AllowedMemberModel {
  final String id;
  final String phoneNumber;
  final String? name;
  final bool isActive;
  final DateTime addedAt;
  final String? addedBy;

  AllowedMemberModel({
    required this.id,
    required this.phoneNumber,
    this.name,
    this.isActive = true,
    required this.addedAt,
    this.addedBy,
  });

  factory AllowedMemberModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return AllowedMemberModel(
      id: doc.id,
      phoneNumber: data['phoneNumber'] ?? '',
      name: data['name'],
      isActive: data['isActive'] ?? true,
      addedAt: (data['addedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      addedBy: data['addedBy'],
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'phoneNumber': phoneNumber,
      'name': name,
      'isActive': isActive,
      'addedAt': Timestamp.fromDate(addedAt),
      'addedBy': addedBy,
    };
  }

  AllowedMemberModel copyWith({
    String? id,
    String? phoneNumber,
    String? name,
    bool? isActive,
    DateTime? addedAt,
    String? addedBy,
  }) {
    return AllowedMemberModel(
      id: id ?? this.id,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      name: name ?? this.name,
      isActive: isActive ?? this.isActive,
      addedAt: addedAt ?? this.addedAt,
      addedBy: addedBy ?? this.addedBy,
    );
  }
}