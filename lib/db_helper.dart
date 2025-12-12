import 'package:cloud_firestore/cloud_firestore.dart';

// MODEL REPORT
class ReportModel {
  final String id;
  final String title;
  final String description;
  final double latitude;
  final double longitude;
  final String photoUrl;
  final String createdAt;

  ReportModel({
    required this.id,
    required this.title,
    required this.description,
    required this.latitude,
    required this.longitude,
    required this.photoUrl,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "title": title,
      "description": description,
      "latitude": latitude,
      "longitude": longitude,
      "photoUrl": photoUrl,
      "createdAt": createdAt,
    };
  }

  factory ReportModel.fromMap(Map<String, dynamic> map) {
    return ReportModel(
      id: map["id"],
      title: map["title"],
      description: map["description"],
      latitude: map["latitude"],
      longitude: map["longitude"],
      photoUrl: map["photoUrl"],
      createdAt: map["createdAt"],
    );
  }
}

// FIRESTORE HELPER
class DBHelper {
  final CollectionReference reportsRef =
  FirebaseFirestore.instance.collection("reports");

  // Create
  Future<void> addReport(ReportModel report) async {
    await reportsRef.doc(report.id).set(report.toMap());
  }

  // Read
  Future<List<ReportModel>> getReports() async {
    final snapshot = await reportsRef.get();
    return snapshot.docs
        .map((doc) =>
        ReportModel.fromMap(doc.data() as Map<String, dynamic>))
        .toList();
  }

  // Delete
  Future<void> deleteReport(String id) async {
    await reportsRef.doc(id).delete();
  }
}
