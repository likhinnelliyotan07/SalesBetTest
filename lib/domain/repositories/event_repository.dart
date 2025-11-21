import '../entities/event_entity.dart';

/// Event Repository Interface
/// Defines contracts for event data operations
abstract class EventRepository {
  /// Get all events
  Future<List<EventEntity>> getAllEvents();

  /// Get events stream
  Stream<List<EventEntity>> getEventsStream();

  /// Get event by ID
  Future<EventEntity> getEventById(String eventId);

  /// Get event stream
  Stream<EventEntity> getEventStream(String eventId);

  /// Get live events
  Future<List<EventEntity>> getLiveEvents();

  /// Get live events stream
  Stream<List<EventEntity>> getLiveEventsStream();

  /// Get upcoming events
  Future<List<EventEntity>> getUpcomingEvents();

  /// Get completed events
  Future<List<EventEntity>> getCompletedEvents();

  /// Get events by team
  Future<List<EventEntity>> getEventsByTeam(String teamId);

  /// Increment viewers count
  Future<void> incrementViewersCount(String eventId);

  /// Decrement viewers count
  Future<void> decrementViewersCount(String eventId);
}

