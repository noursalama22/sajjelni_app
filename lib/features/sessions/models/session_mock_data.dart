import 'session_data.dart';

/// Static mock data that mirrors the Figma design.
/// Replace with real data-source calls when backend is ready.
const List<SessionData> mockTodaySessions = [
  SessionData(
    name: 'مخيم اليرموك / مركز التدريب',
    date: '20 Oct 2023',
    total: 0,
    pending: 30,
    submitted: 120,
    status: SessionStatus.syncing,
  ),
  SessionData(
    name: 'مدرسة الأمل / القنيطرة',
    date: '20 Oct 2023',
    total: 8,
    pending: 74,
    submitted: 10,
    status: SessionStatus.error,
  ),
];

const List<SessionData> mockYesterdaySessions = [
  SessionData(
    name: 'مركز الرعاية الصحية',
    date: '19 Oct 2023',
    total: 10,
    pending: 0,
    submitted: 210,
    status: SessionStatus.completed,
  ),
];
