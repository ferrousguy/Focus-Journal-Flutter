import 'package:uuid/uuid.dart';

class JournalEntry {
  final String id;
  final DateTime date;
  final String entry;
  
  JournalEntry({
    String? id,
    DateTime? date,
    required this.entry,
  }) : id = id ?? const Uuid().v4(),
       date = date ?? DateTime.now();
  
  JournalEntry copyWith({
    String? id,
    DateTime? date,
    String? entry,
  }) {
    return JournalEntry(
      id: id ?? this.id,
      date: date ?? this.date,
      entry: entry ?? this.entry,
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'date': date.toIso8601String(),
      'entry': entry,
    };
  }
  
  factory JournalEntry.fromJson(Map<String, dynamic> json) {
    return JournalEntry(
      id: json['id'],
      date: DateTime.parse(json['date']),
      entry: json['entry'],
    );
  }
}