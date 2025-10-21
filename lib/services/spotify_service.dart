import 'dart:convert';
import 'package:http/http.dart' as http;

class SpotifyService {
  // URL token proxy dari outline
  static const String tokenProxyUrl = 'https://spotify-token-api-rho.vercel.app/api/spotify-token';
  static const String apiBaseUrl = 'https://api.spotify.com/v1';
  
  String? _accessToken;
  DateTime? _tokenExpiry;

  // Mendapatkan token akses
  Future<String?> _getAccessToken() async {
    // Cek apakah token masih valid
    if (_accessToken != null && _tokenExpiry != null && DateTime.now().isBefore(_tokenExpiry!)) {
      return _accessToken;
    }

    try {
      // Dapatkan token baru dari proxy
      final response = await http.get(Uri.parse(tokenProxyUrl));
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        _accessToken = data['access_token'];
        
        // Set waktu kedaluwarsa token (biasanya 1 jam)
        _tokenExpiry = DateTime.now().add(Duration(seconds: data['expires_in'] ?? 3600));
        return _accessToken;
      } else {
        throw Exception('Failed to get Spotify token: ${response.statusCode}');
      }
    } catch (e) {
      print('Error getting Spotify token: $e');
      return null;
    }
  }

  // Mencari lagu di Spotify
  Future<List<Map<String, dynamic>>> searchSongs(String query) async {
    if (query.isEmpty) return [];
    
    try {
      final token = await _getAccessToken();
      if (token == null) return [];

      final response = await http.get(
        Uri.parse('$apiBaseUrl/search?q=$query&type=track&limit=10'),
        headers: {'Authorization': 'Bearer $token'},
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final items = data['tracks']['items'] as List;
        
        return items.map((item) {
          return {
            'id': item['id'],
            'title': item['name'],
            'artist': item['artists'][0]['name'],
            'albumImageUrl': item['album']['images'].isNotEmpty 
                ? item['album']['images'][0]['url'] 
                : '',
          };
        }).toList();
      } else {
        throw Exception('Failed to search songs: ${response.statusCode}');
      }
    } catch (e) {
      print('Error searching songs: $e');
      return [];
    }
  }

  // Pencarian berdasarkan emosi (menggunakan pemetaan kata kunci)
  // Sekarang mendukung label dari model HF: sadness, joy, love, anger, fear, surprise
  Future<List<Map<String, dynamic>>> searchSongsByEmotion(String emotion) async {
    // Kata kunci berdasarkan emosi dan sinonim
    Map<String, String> emotionKeywords = {
      // Emosi bawaan aplikasi
      'happy': 'happy upbeat cheerful',
      'sad': 'sad melancholy heartbreak',
      'angry': 'angry rage intense',
      'calm': 'calm peaceful relaxing',
      'energetic': 'energetic dance party',
      'romantic': 'love romantic passion',
      // Label dari model HF
      'joy': 'happy upbeat cheerful',
      'sadness': 'sad melancholy heartbreak',
      'love': 'love romantic passion',
      'anger': 'angry rage intense',
      // Untuk fear dan surprise tidak ada padanan langsung; gunakan kata kunci umum
      'fear': 'anxious ambient mellow calm',
      'surprise': 'adventure energetic upbeat',
    };

    // Tentukan kata kunci pencarian berdasarkan emosi
    String searchKeyword = emotionKeywords[emotion.toLowerCase()] ?? emotion;
    
    try {
      final token = await _getAccessToken();
      if (token == null) return [];

      final response = await http.get(
        Uri.parse('$apiBaseUrl/search?q=$searchKeyword&type=track&limit=10'),
        headers: {'Authorization': 'Bearer $token'},
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final items = data['tracks']['items'] as List;
        
        return items.map((item) {
          return {
            'id': item['id'],
            'title': item['name'],
            'artist': item['artists'][0]['name'],
            'albumImageUrl': item['album']['images'].isNotEmpty 
                ? item['album']['images'][0]['url'] 
                : '',
          };
        }).toList();
      } else {
        throw Exception('Failed to search songs by emotion: ${response.statusCode}');
      }
    } catch (e) {
      print('Error searching songs by emotion: $e');
      return [];
    }
  }
}