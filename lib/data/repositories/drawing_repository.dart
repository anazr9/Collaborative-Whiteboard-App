import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cola_draw/data/models/drawn_line.dart';

class DrawingRepository {
  final FirebaseFirestore _firestore;

  DrawingRepository({required FirebaseFirestore firestore})
    : _firestore = firestore;

  // Stream to get real-time updates for a specific drawing room
  Stream<List<DrawnLine>> getDrawingStream(String roomId) {
    return _firestore.collection('drawings').doc(roomId).snapshots().map((
      snapshot,
    ) {
      if (snapshot.exists && snapshot.data() != null) {
        final data = snapshot.data()!;
        final linesData = (data['lines'] as List);
        return linesData.map((line) => DrawnLine.fromJson(line)).toList();
      }
      return []; // Return an empty list if the document doesn't exist
    });
  }

  // Update the entire drawing state in Firestore
  Future<void> updateDrawing(String roomId, List<DrawnLine> lines) async {
    final linesJson = lines.map((line) => line.toJson()).toList();
    await _firestore.collection('drawings').doc(roomId).set({
      'lines': linesJson,
    });
  }
}
