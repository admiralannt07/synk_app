import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../config/theme.dart';
import '../services/spotify_service.dart';
import '../widgets/aurora_background.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/glass_container.dart';
import '../services/emotion_service.dart';

class EmotionSearchScreen extends StatefulWidget {
  final Function() onBackPressed;
  final Function(int) onNavigate;
  
  const EmotionSearchScreen({
    Key? key,
    required this.onBackPressed,
    required this.onNavigate,
  }) : super(key: key);

  @override
  State<EmotionSearchScreen> createState() => _EmotionSearchScreenState();
}

class _EmotionSearchScreenState extends State<EmotionSearchScreen> {
  final TextEditingController _emotionController = TextEditingController();
  final SpotifyService _spotifyService = SpotifyService();
  final EmotionService _emotionService = EmotionService();
  List<Map<String, dynamic>> _searchResults = [];
  bool _isSearching = false;
  String _lastSearchQuery = '';
  String? _predictedEmotion;
  List<Map<String, dynamic>> _emotionScores = [];

  @override
  void dispose() {
    _emotionController.dispose();
    super.dispose();
  }

  Future<void> _searchSongsByEmotion() async {
    if (_emotionController.text.isEmpty) return;
    
    setState(() {
      _isSearching = true;
      _lastSearchQuery = _emotionController.text;
      _predictedEmotion = null;
      _emotionScores = [];
    });
    
    // 1) Klasifikasi emosi menggunakan Hugging Face
    final predictions = await _emotionService.classifyEmotion(_emotionController.text);
    String? topLabel;
    if (predictions.isNotEmpty) {
      predictions.sort((a, b) => (b['score'] as double).compareTo(a['score'] as double));
      topLabel = predictions.first['label'] as String;
    }

    // 2) Cari lagu di Spotify berdasarkan emosi hasil klasifikasi (fallback ke input teks jika null)
    final effectiveEmotion = topLabel ?? _emotionController.text;
    final results = await _spotifyService.searchSongsByEmotion(effectiveEmotion);
    
    setState(() {
      _searchResults = results;
      _isSearching = false;
      _predictedEmotion = topLabel;
      _emotionScores = predictions;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AuroraBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text('Song by Emotion'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: widget.onBackPressed,
          ),
        ),
        body: Column(
          children: [
            // Emotion Input
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Ceritakan perasaanmu saat ini...',
                    style: GoogleFonts.montserrat(
                      color: AppTheme.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  
                  const SizedBox(height: 16),
                  
                  GlassContainer(
                    padding: const EdgeInsets.all(16),
                    child: TextField(
                      controller: _emotionController,
                      style: GoogleFonts.montserrat(color: AppTheme.white),
                      decoration: const InputDecoration(
                        hintText: 'Contoh: Aku merasa sedih dan kesepian...',
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        filled: false,
                        contentPadding: EdgeInsets.symmetric(vertical: 8),
                      ),
                      maxLines: 4,
                    ),
                  ),
                  
                  const SizedBox(height: 20),
                  
                  Center(
                    child: ElevatedButton.icon(
                      onPressed: _searchSongsByEmotion,
                      icon: const Icon(Icons.search),
                      label: Text(
                        'Cari Lagu',
                        style: GoogleFonts.montserrat(
                          color: AppTheme.nearBlack,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.vividCyan,
                        foregroundColor: AppTheme.nearBlack,
                        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  if (_predictedEmotion != null)
                    Center(
                      child: Text(
                        'Prediksi emosi: ${_predictedEmotion!}',
                        style: GoogleFonts.montserrat(
                          color: AppTheme.lightSlateGrey,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            
            // Results
            Expanded(
              child: _isSearching
                  ? const Center(child: CircularProgressIndicator(color: AppTheme.vividCyan))
                  : _searchResults.isEmpty && _lastSearchQuery.isNotEmpty
                      ? Center(
                          child: Text(
                            'Tidak ada lagu yang ditemukan',
                            style: GoogleFonts.montserrat(color: AppTheme.lightSlateGrey),
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.only(bottom: 100),
                          itemCount: _searchResults.length,
                          itemBuilder: (context, index) {
                            final song = _searchResults[index];
                            return GlassContainer(
                              margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                              padding: const EdgeInsets.all(12),
                              child: Row(
                                children: [
                                  // Album Cover
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: song['albumImageUrl'].isNotEmpty
                                        ? Image.network(
                                            song['albumImageUrl'],
                                            width: 60,
                                            height: 60,
                                            fit: BoxFit.cover,
                                            errorBuilder: (context, error, stackTrace) {
                                              return _buildPlaceholderImage();
                                            },
                                          )
                                        : _buildPlaceholderImage(),
                                  ),
                                  
                                  const SizedBox(width: 16),
                                  
                                  // Song Info
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          song['title'],
                                          style: GoogleFonts.montserrat(
                                            color: AppTheme.white,
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          song['artist'],
                                          style: GoogleFonts.montserrat(
                                            color: AppTheme.lightSlateGrey,
                                            fontSize: 14,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
            ),
          ],
        ),
        bottomNavigationBar: KembaliNavBar(
          onHomePressed: () => widget.onNavigate(0),
          onBackPressed: widget.onBackPressed,
          onJournalListPressed: () => widget.onNavigate(2),
        ),
      ),
    );
  }

  Widget _buildPlaceholderImage() {
    return Container(
      width: 60,
      height: 60,
      color: AppTheme.darkSapphire,
      child: const Icon(
        Icons.music_note,
        color: AppTheme.vividCyan,
        size: 30,
      ),
    );
  }
}