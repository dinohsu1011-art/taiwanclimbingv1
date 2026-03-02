class GradeUtils {
  static const Map<int, String> vToFont = {
    0: '4',
    1: '5',
    2: '5+',
    3: '6A/6A+',
    4: '6B/6B+',
    5: '6C/6C+',
    6: '7A',
    7: '7A+',
    8: '7B/7B+',
    9: '7C',
    10: '7C+',
    11: '8A',
    12: '8A+',
    13: '8B',
    14: '8B+',
    15: '8C',
  };

  static String vGradeLabel(int v) => 'V$v';
  static String fontGrade(int v) => vToFont[v] ?? '?';
  static String fullGradeLabel(int v) => 'V$v (${fontGrade(v)})';

  static List<int> get allGrades => List.generate(16, (i) => i);
}
