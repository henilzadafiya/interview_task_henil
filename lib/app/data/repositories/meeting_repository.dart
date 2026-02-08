import 'package:interview_task_henil/app/core/utils/date_helper.dart';
import 'package:interview_task_henil/app/data/models/meeting_model.dart';
import 'package:interview_task_henil/app/data/providers/meeting_provider.dart';
import 'package:uuid/uuid.dart';

class MeetingRepository {
  final MeetingProvider _meetingProvider;
  final _uuid = const Uuid();

  MeetingRepository(this._meetingProvider);

  Stream<List<MeetingModel>> getMeetingsByDate(String userId, DateTime date) {
    final dateString = DateHelper.formatDate(date);
    return _meetingProvider.getMeetingsByDate(userId, dateString);
  }

  Future<void> addMeeting({
    required String userId,
    required String title,
    required String description,
    required DateTime dateTime,
  }) async {
    final now = DateTime.now();
    final meeting = MeetingModel(
      id: _uuid.v4(),
      title: title,
      description: description,
      dateTime: dateTime,
      date: DateHelper.formatDate(dateTime),
      createdAt: now,
      updatedAt: now,
    );

    await _meetingProvider.addMeeting(userId, meeting);
  }

  Future<void> updateMeeting({
    required String userId,
    required MeetingModel meeting,
    required String title,
    required String description,
    required DateTime dateTime,
  }) async {
    final updatedMeeting = meeting.copyWith(
      title: title,
      description: description,
      dateTime: dateTime,
      date: DateHelper.formatDate(dateTime),
      updatedAt: DateTime.now(),
    );

    await _meetingProvider.updateMeeting(userId, updatedMeeting);
  }

  Future<void> deleteMeeting(String userId, String meetingId) async {
    await _meetingProvider.deleteMeeting(userId, meetingId);
  }
}
