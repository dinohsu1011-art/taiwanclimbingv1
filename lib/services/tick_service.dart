import '../config/supabase_config.dart';
import '../models/tick.dart';
import '../models/project.dart';
import '../models/session.dart';
import '../utils/case_utils.dart';

class TickService {
  String? get _userId => supabase.auth.currentUser?.id;

  Future<List<Tick>> fetchTicks() async {
    final uid = _userId;
    if (uid == null) return [];
    final data = await supabase
        .from('ticks')
        .select()
        .eq('user_id', uid)
        .order('ticked_at', ascending: false);
    return (data as List<dynamic>)
        .map((e) => Tick.fromJson(toCamel(e as Map<String, dynamic>)))
        .toList();
  }

  Future<void> addTick({
    required String problemId,
    required TickType tickType,
    String? sessionId,
    String? notes,
    double? rating,
  }) async {
    final uid = _userId;
    if (uid == null) throw Exception('Not authenticated');
    await supabase.from('ticks').upsert({
      'user_id': uid,
      'problem_id': problemId,
      'tick_type': tickType.name,
      'session_id': sessionId,
      'notes': notes,
      'rating': rating,
      'ticked_at': DateTime.now().toIso8601String(),
    });
  }

  Future<void> deleteTick(String tickId) async {
    await supabase.from('ticks').delete().eq('id', tickId);
  }

  Future<List<Project>> fetchProjects() async {
    final uid = _userId;
    if (uid == null) return [];
    final data = await supabase
        .from('projects')
        .select()
        .eq('user_id', uid)
        .order('created_at', ascending: false);
    return (data as List<dynamic>)
        .map((e) => Project.fromJson(toCamel(e as Map<String, dynamic>)))
        .toList();
  }

  Future<void> addProject({
    required String problemId,
    ProjectStatus status = ProjectStatus.wishlist,
    String? notes,
  }) async {
    final uid = _userId;
    if (uid == null) throw Exception('Not authenticated');
    await supabase.from('projects').upsert({
      'user_id': uid,
      'problem_id': problemId,
      'status': status.name,
      'notes': notes,
    });
  }

  Future<void> removeProject(String projectId) async {
    await supabase.from('projects').delete().eq('id', projectId);
  }

  Future<List<ClimbingSession>> fetchSessions() async {
    final uid = _userId;
    if (uid == null) return [];
    final data = await supabase
        .from('sessions')
        .select()
        .eq('user_id', uid)
        .order('date', ascending: false);
    return (data as List<dynamic>)
        .map((e) => ClimbingSession.fromJson(toCamel(e as Map<String, dynamic>)))
        .toList();
  }

  Future<ClimbingSession> createSession({
    String? areaId,
    required DateTime date,
    String? weather,
    int? temperature,
    String? notes,
  }) async {
    final uid = _userId;
    if (uid == null) throw Exception('Not authenticated');
    final data = await supabase.from('sessions').insert({
      'user_id': uid,
      'area_id': areaId,
      'date': date.toIso8601String().split('T').first,
      'weather': weather,
      'temperature': temperature,
      'notes': notes,
    }).select().single();
    return ClimbingSession.fromJson(toCamel(data));
  }
}
