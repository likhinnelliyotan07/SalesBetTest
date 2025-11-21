import 'package:cloud_firestore/cloud_firestore.dart';
import '../../core/constants/app_constants.dart';
import '../../domain/entities/event_entity.dart';
import '../../domain/repositories/event_repository.dart';
import '../models/event_model.dart';

/// Event Repository Implementation
class EventRepositoryImpl implements EventRepository {
  final FirebaseFirestore _firestore;

  EventRepositoryImpl({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  @override
  Future<List<EventEntity>> getAllEvents() async {
    try {
      final snapshot = await _firestore
          .collection(AppConstants.eventsCollection)
          .orderBy('startTime', descending: true)
          .get();

      return snapshot.docs.map((doc) => EventModel.fromFirestore(doc)).toList();
    } catch (e) {
      throw Exception('Failed to get events: $e');
    }
  }

  @override
  Stream<List<EventEntity>> getEventsStream() {
    return _firestore
        .collection(AppConstants.eventsCollection)
        .orderBy('startTime', descending: true)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => EventModel.fromFirestore(doc)).toList());
  }

  @override
  Future<EventEntity> getEventById(String eventId) async {
    try {
      final doc = await _firestore
          .collection(AppConstants.eventsCollection)
          .doc(eventId)
          .get();

      if (!doc.exists) {
        throw Exception('Event not found');
      }

      return EventModel.fromFirestore(doc);
    } catch (e) {
      throw Exception('Failed to get event: $e');
    }
  }

  @override
  Stream<EventEntity> getEventStream(String eventId) {
    return _firestore
        .collection(AppConstants.eventsCollection)
        .doc(eventId)
        .snapshots()
        .map((doc) => EventModel.fromFirestore(doc));
  }

  @override
  Future<List<EventEntity>> getLiveEvents() async {
    try {
      final snapshot = await _firestore
          .collection(AppConstants.eventsCollection)
          .where('status', isEqualTo: AppConstants.eventStatusLive)
          .orderBy('startTime', descending: true)
          .get();

      return snapshot.docs.map((doc) => EventModel.fromFirestore(doc)).toList();
    } catch (e) {
      throw Exception('Failed to get live events: $e');
    }
  }

  @override
  Stream<List<EventEntity>> getLiveEventsStream() {
    return _firestore
        .collection(AppConstants.eventsCollection)
        .where('status', isEqualTo: AppConstants.eventStatusLive)
        .orderBy('startTime', descending: true)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => EventModel.fromFirestore(doc)).toList());
  }

  @override
  Future<List<EventEntity>> getUpcomingEvents() async {
    try {
      final snapshot = await _firestore
          .collection(AppConstants.eventsCollection)
          .where('status', isEqualTo: AppConstants.eventStatusUpcoming)
          .orderBy('startTime', descending: false)
          .get();

      return snapshot.docs.map((doc) => EventModel.fromFirestore(doc)).toList();
    } catch (e) {
      throw Exception('Failed to get upcoming events: $e');
    }
  }

  @override
  Future<List<EventEntity>> getCompletedEvents() async {
    try {
      final snapshot = await _firestore
          .collection(AppConstants.eventsCollection)
          .where('status', isEqualTo: AppConstants.eventStatusCompleted)
          .orderBy('startTime', descending: true)
          .limit(20)
          .get();

      return snapshot.docs.map((doc) => EventModel.fromFirestore(doc)).toList();
    } catch (e) {
      throw Exception('Failed to get completed events: $e');
    }
  }

  @override
  Future<List<EventEntity>> getEventsByTeam(String teamId) async {
    try {
      final homeEvents = await _firestore
          .collection(AppConstants.eventsCollection)
          .where('homeTeamId', isEqualTo: teamId)
          .get();

      final awayEvents = await _firestore
          .collection(AppConstants.eventsCollection)
          .where('awayTeamId', isEqualTo: teamId)
          .get();

      final allDocs = [...homeEvents.docs, ...awayEvents.docs];
      final events = allDocs.map((doc) => EventModel.fromFirestore(doc)).toList();
      
      events.sort((a, b) => b.startTime.compareTo(a.startTime));
      
      return events;
    } catch (e) {
      throw Exception('Failed to get events by team: $e');
    }
  }

  @override
  Future<void> incrementViewersCount(String eventId) async {
    try {
      await _firestore
          .collection(AppConstants.eventsCollection)
          .doc(eventId)
          .update({'viewersCount': FieldValue.increment(1)});
    } catch (e) {
      throw Exception('Failed to increment viewers count: $e');
    }
  }

  @override
  Future<void> decrementViewersCount(String eventId) async {
    try {
      await _firestore
          .collection(AppConstants.eventsCollection)
          .doc(eventId)
          .update({'viewersCount': FieldValue.increment(-1)});
    } catch (e) {
      throw Exception('Failed to decrement viewers count: $e');
    }
  }
}

