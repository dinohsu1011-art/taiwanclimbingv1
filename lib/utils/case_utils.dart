const _months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];

String formatDate(DateTime dt) => '${_months[dt.month - 1]} ${dt.day}, ${dt.year}';

Map<String, dynamic> toCamel(Map<String, dynamic> row) {
  return {
    for (final entry in row.entries) _snakeToCamel(entry.key): entry.value,
  };
}

String _snakeToCamel(String snake) {
  final parts = snake.split('_');
  if (parts.length == 1) return snake;
  return parts.first +
      parts.skip(1).map((p) {
        if (p.isEmpty) return '';
        return p[0].toUpperCase() + (p.length > 1 ? p.substring(1) : '');
      }).join();
}
