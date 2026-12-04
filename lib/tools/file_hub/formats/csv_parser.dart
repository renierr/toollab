import 'dart:convert';

class CsvTable {
  final String delimiter;
  final List<List<String>> rows;

  const CsvTable(this.delimiter, this.rows);

  int get columnCount =>
      rows.fold(0, (max, row) => row.length > max ? row.length : max);
}

class CsvParser {
  CsvParser._();

  static const _candidates = [',', ';', '\t', '|'];

  static CsvTable parse(List<int> bytes, {int maxRows = 100000}) {
    var text = utf8.decode(bytes, allowMalformed: true);
    if (text.startsWith('﻿')) text = text.substring(1);
    final delimiter = detectDelimiter(text);
    return CsvTable(delimiter, parseText(text, delimiter, maxRows: maxRows));
  }

  /// Picks the candidate splitting the first lines into the most equal,
  /// non-trivial column counts.
  static String detectDelimiter(String text) {
    final sample = text.split('\n').take(10).where((l) => l.trim().isNotEmpty);
    var best = ',';
    var bestScore = 0;
    for (final d in _candidates) {
      final counts = sample.map((l) => _countOutsideQuotes(l, d)).toList();
      if (counts.isEmpty || counts.first == 0) continue;
      final consistent = counts.where((c) => c == counts.first).length;
      final score = consistent * 100 + counts.first;
      if (score > bestScore) {
        bestScore = score;
        best = d;
      }
    }
    return best;
  }

  static int _countOutsideQuotes(String line, String d) {
    var quoted = false;
    var count = 0;
    for (var i = 0; i < line.length; i++) {
      if (line[i] == '"') quoted = !quoted;
      if (!quoted && line[i] == d) count++;
    }
    return count;
  }

  static List<List<String>> parseText(
    String text,
    String delimiter, {
    int maxRows = 100000,
  }) {
    final rows = <List<String>>[];
    var row = <String>[];
    final field = StringBuffer();
    var quoted = false;
    var i = 0;
    while (i < text.length && rows.length < maxRows) {
      final ch = text[i];
      if (quoted) {
        if (ch == '"') {
          if (i + 1 < text.length && text[i + 1] == '"') {
            field.write('"');
            i += 2;
            continue;
          }
          quoted = false;
        } else {
          field.write(ch);
        }
      } else if (ch == '"' && field.isEmpty) {
        quoted = true;
      } else if (ch == delimiter) {
        row.add(field.toString());
        field.clear();
      } else if (ch == '\n' || ch == '\r') {
        if (ch == '\r' && i + 1 < text.length && text[i + 1] == '\n') i++;
        row.add(field.toString());
        field.clear();
        if (!(row.length == 1 && row.first.isEmpty)) rows.add(row);
        row = <String>[];
      } else {
        field.write(ch);
      }
      i++;
    }
    if (field.isNotEmpty || row.isNotEmpty) {
      row.add(field.toString());
      rows.add(row);
    }
    return rows;
  }
}
