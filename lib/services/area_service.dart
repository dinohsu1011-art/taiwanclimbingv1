import '../config/supabase_config.dart';
import '../models/area.dart';
import '../models/subarea.dart';
import '../models/boulder.dart';
import '../models/problem.dart';
import '../models/problem_photo.dart';
import '../utils/case_utils.dart';

class AreaService {
  Future<List<Area>> fetchAreas() async {
    final data = await supabase
        .from('areas')
        .select()
        .order('name_en');
    return (data as List<dynamic>)
        .map((e) => Area.fromJson(toCamel(e as Map<String, dynamic>)))
        .toList();
  }

  Future<List<Subarea>> fetchSubareas() async {
    final data = await supabase
        .from('subareas')
        .select()
        .order('name_en');
    return (data as List<dynamic>)
        .map((e) => Subarea.fromJson(toCamel(e as Map<String, dynamic>)))
        .toList();
  }

  Future<List<Subarea>> fetchSubareasForArea(String areaId) async {
    final data = await supabase
        .from('subareas')
        .select()
        .eq('area_id', areaId)
        .order('name_en');
    return (data as List<dynamic>)
        .map((e) => Subarea.fromJson(toCamel(e as Map<String, dynamic>)))
        .toList();
  }

  Future<List<Boulder>> fetchBoulders() async {
    final data = await supabase
        .from('boulders')
        .select()
        .order('name_en');
    return (data as List<dynamic>)
        .map((e) => Boulder.fromJson(toCamel(e as Map<String, dynamic>)))
        .toList();
  }

  Future<List<Boulder>> fetchBouldersForSubarea(String subareaId) async {
    final data = await supabase
        .from('boulders')
        .select()
        .eq('subarea_id', subareaId)
        .order('name_en');
    return (data as List<dynamic>)
        .map((e) => Boulder.fromJson(toCamel(e as Map<String, dynamic>)))
        .toList();
  }

  Future<List<Problem>> fetchProblems() async {
    final data = await supabase
        .from('problems')
        .select()
        .order('v_grade');
    return (data as List<dynamic>)
        .map((e) => Problem.fromJson(toCamel(e as Map<String, dynamic>)))
        .toList();
  }

  Future<List<Problem>> fetchProblemsForBoulder(String boulderId) async {
    final data = await supabase
        .from('problems')
        .select()
        .eq('boulder_id', boulderId)
        .order('v_grade');
    return (data as List<dynamic>)
        .map((e) => Problem.fromJson(toCamel(e as Map<String, dynamic>)))
        .toList();
  }

  Future<List<ProblemPhoto>> fetchPhotos(String problemId) async {
    final data = await supabase
        .from('problem_photos')
        .select()
        .eq('problem_id', problemId)
        .order('sort_order');
    return (data as List<dynamic>)
        .map((e) => ProblemPhoto.fromJson(toCamel(e as Map<String, dynamic>)))
        .toList();
  }
}
