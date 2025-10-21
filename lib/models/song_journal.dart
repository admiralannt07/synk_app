class SongJournal {
  final String id;
  final String songTitle;
  final String artist;
  final String albumImageUrl;
  final String note;
  final DateTime createdAt;

  SongJournal({
    required this.id,
    required this.songTitle,
    required this.artist,
    required this.albumImageUrl,
    required this.note,
    required this.createdAt,
  });

  // Konversi dari JSON ke objek SongJournal
  factory SongJournal.fromJson(Map<String, dynamic> json) {
    return SongJournal(
      id: json['id'],
      songTitle: json['songTitle'],
      artist: json['artist'],
      albumImageUrl: json['albumImageUrl'] ?? '',
      note: json['note'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  // Konversi dari objek SongJournal ke JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'songTitle': songTitle,
      'artist': artist,
      'albumImageUrl': albumImageUrl,
      'note': note,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}