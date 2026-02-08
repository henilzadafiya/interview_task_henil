import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:interview_task_henil/app/core/constants/app_constants.dart';
import 'package:interview_task_henil/app/data/models/meeting_model.dart';

class MeetingProvider {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> _meetingsRef(String userId) {
    return _firestore
        .collection(AppConstants.usersCollection)
        .doc(userId)
        .collection(AppConstants.meetingsCollection);
  }

  Stream<List<MeetingModel>> getMeetingsByDate(String userId, String date) {
    return _meetingsRef(userId)
        .where('date', isEqualTo: date)
        .snapshots()
        .map((snapshot) {
      final meetings =
          snapshot.docs.map((doc) => MeetingModel.fromMap(doc.data())).toList();
      meetings.sort((a, b) => a.dateTime.compareTo(b.dateTime));
      return meetings;
    });
  }

  Future<void> addMeeting(String userId, MeetingModel meeting) async {
    await _meetingsRef(userId).doc(meeting.id).set(meeting.toMap());
  }

  Future<void> updateMeeting(String userId, MeetingModel meeting) async {
    await _meetingsRef(userId).doc(meeting.id).update(meeting.toMap());
  }

  Future<void> deleteMeeting(String userId, String meetingId) async {
    await _meetingsRef(userId).doc(meetingId).delete();
  }
}
