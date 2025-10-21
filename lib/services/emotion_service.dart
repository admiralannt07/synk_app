import 'dart:convert';
import 'package:http/http.dart' as http;

/// EmotionService integrates Hugging Face Inference API
/// Model: bhadresh-savani/bert-base-uncased-emotion
/// Labels: sadness, joy, love, anger, fear, surprise
/// IMPORTANT: For production, DO NOT expose your HF token in client apps.
/// Use a secure backend proxy to call the Inference API.
class EmotionService {
  static const String _modelUrl =
      'https://api-inference.huggingface.co/models/bhadresh-savani/bert-base-uncased-emotion';

  // Read token via --dart-define=HF_API_TOKEN=your_token
  // Example run: flutter run -d chrome --dart-define=HF_API_TOKEN=hf_XXXXXXXX lib/main.dart
  static const String? _hfToken = String.fromEnvironment('HF_API_TOKEN');

  // Optional: proxy endpoint (e.g., Vercel) if you don't want to expose HF token to clients
  // Set via: --dart-define=EMOTION_PROXY_URL=https://your-vercel-app.vercel.app/api/emotion
  static const String? _emotionProxyUrl = String.fromEnvironment('EMOTION_PROXY_URL');

  Future<List<Map<String, dynamic>>> classifyEmotion(String text) async {
    if (text.trim().isEmpty) return [];

    try {
      // Decide endpoint: direct HF if token exists, else use proxy if provided
      final bool useDirectHF = _hfToken != null && _hfToken!.isNotEmpty;
      final String endpoint = useDirectHF
          ? _modelUrl
          : (_emotionProxyUrl ?? _modelUrl); // fallback to HF (likely to fail without token)

      final headers = {
        'Content-Type': 'application/json',
        if (useDirectHF) 'Authorization': 'Bearer $_hfToken',
      };

      final response = await http.post(
        Uri.parse(endpoint),
        headers: headers,
        // Include options.wait_for_model to reduce 503 warmup
        body: json.encode({'inputs': text, 'options': {'wait_for_model': true}}),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        // Expected: [[{"label":"joy","score":0.97}, ...]] OR {"predictions": [...] } if proxy wraps
        List<dynamic> topList;
        if (data is List) {
          topList = data.isNotEmpty ? (data[0] as List) : [];
        } else if (data is Map && data['predictions'] is List) {
          topList = data['predictions'] as List;
        } else {
          topList = [];
        }

        return topList
            .map((e) => {
                  'label': e['label'] as String,
                  'score': (e['score'] as num).toDouble(),
                })
            .toList();
      } else if (response.statusCode == 503) {
        // Model warming up; consider retry logic in production
        return [];
      } else {
        print('Emotion classify error: ${response.statusCode} ${response.body}');
        return [];
      }
    } catch (e) {
      print('Error calling emotion classify: $e');
      return [];
    }
  }
}