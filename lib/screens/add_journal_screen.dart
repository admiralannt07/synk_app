import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../config/theme.dart';
import '../models/song_journal.dart';
import '../providers/journal_provider.dart';
import '../services/spotify_service.dart';
import '../widgets/aurora_background.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/glass_container.dart';

class AddJournalScreen extends StatefulWidget {
  final Function() onBackPressed;
  final Function(int) onNavigate;
  
  const AddJournalScreen({
    Key? key,
    required this.onBackPressed,
    required this.onNavigate,
  }) : super(key: key);

  @override
  State<AddJournalScreen> createState() => _AddJournalScreenState();
}

class _AddJournalScreenState extends State<AddJournalScreen> {
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _artistController = TextEditingController();
  final TextEditingController _albumUrlController = TextEditingController();
  final TextEditingController _noteController = TextEditingController();
  
  final SpotifyService _spotifyService = SpotifyService();
  List<Map<String, dynamic>> _searchResults = [];
  bool _isSearching = false;
  Map<String, dynamic>? _selectedSong;

  @override
  void dispose() {
    _searchController.dispose();
    _titleController.dispose();
    _artistController.dispose();
    _albumUrlController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _searchSongs() async {
    if (_searchController.text.isEmpty) return;
    
    setState(() {
      _isSearching = true;
    });
    
    final results = await _spotifyService.searchSongs(_searchController.text);
    
    setState(() {
      _searchResults = results;
      _isSearching = false;
    });
  }

  void _selectSong(Map<String, dynamic> song) {
    setState(() {
      _selectedSong = song;
      _titleController.text = song['title'];
      _artistController.text = song['artist'];
      _albumUrlController.text = song['albumImageUrl'];
      _searchResults = [];
      _searchController.clear();
    });
  }

  Future<void> _saveJournal() async {
    if (_titleController.text.isEmpty || _artistController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Judul lagu dan artis harus diisi')),
      );
      return;
    }

    final journalProvider = Provider.of<JournalProvider>(context, listen: false);
    
    final journal = SongJournal(
      id: const Uuid().v4(),
      songTitle: _titleController.text,
      artist: _artistController.text,
      albumImageUrl: _albumUrlController.text,
      note: _noteController.text,
      createdAt: DateTime.now(),
    );
    
    await journalProvider.addJournal(journal);
    
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Jurnal berhasil disimpan')),
      );
      widget.onBackPressed();
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuroraBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text('Tambah Jurnal'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: widget.onBackPressed,
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Tips
              const Text(
                'Tips: Ketik judul atau nama artis di Spotify.\nMemilih hasil akan mengisi form secara otomatis',
                style: TextStyle(
                  color: AppTheme.lightSlateGrey,
                  fontSize: 14,
                ),
              ),
              
              const SizedBox(height: 20),
              
              // Search Bar
              GlassContainer(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: TextField(
                  controller: _searchController,
                  style: const TextStyle(color: AppTheme.white),
                  decoration: InputDecoration(
                    hintText: 'Cari Lagu di Spotify...',
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    filled: false,
                    contentPadding: const EdgeInsets.symmetric(vertical: 8),
                    icon: const Icon(Icons.search, color: AppTheme.lightSlateGrey),
                    suffixIcon: _isSearching
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              color: AppTheme.vividCyan,
                              strokeWidth: 2,
                            ),
                          )
                        : IconButton(
                            icon: const Icon(Icons.arrow_forward, color: AppTheme.vividCyan),
                            onPressed: _searchSongs,
                          ),
                  ),
                  onSubmitted: (_) => _searchSongs(),
                ),
              ),
              
              // Search Results
              if (_searchResults.isNotEmpty)
                Container(
                  margin: const EdgeInsets.only(top: 10),
                  constraints: const BoxConstraints(maxHeight: 200),
                  child: GlassContainer(
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: _searchResults.length,
                      itemBuilder: (context, index) {
                        final song = _searchResults[index];
                        return ListTile(
                          leading: song['albumImageUrl'].isNotEmpty
                              ? Image.network(
                                  song['albumImageUrl'],
                                  width: 40,
                                  height: 40,
                                  fit: BoxFit.cover,
                                )
                              : const Icon(Icons.music_note, color: AppTheme.vividCyan),
                          title: Text(
                            song['title'],
                            style: const TextStyle(color: AppTheme.white),
                          ),
                          subtitle: Text(
                            song['artist'],
                            style: const TextStyle(color: AppTheme.lightSlateGrey),
                          ),
                          onTap: () => _selectSong(song),
                        );
                      },
                    ),
                  ),
                ),
              
              const SizedBox(height: 20),
              
              // Form Fields
              GlassContainer(
                padding: const EdgeInsets.all(16),
                child: TextField(
                  controller: _titleController,
                  style: const TextStyle(color: AppTheme.white),
                  decoration: const InputDecoration(
                    hintText: 'Judul Lagu',
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    filled: false,
                    contentPadding: EdgeInsets.symmetric(vertical: 8),
                  ),
                ),
              ),
              
              const SizedBox(height: 16),
              
              GlassContainer(
                padding: const EdgeInsets.all(16),
                child: TextField(
                  controller: _artistController,
                  style: const TextStyle(color: AppTheme.white),
                  decoration: const InputDecoration(
                    hintText: 'Artis',
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    filled: false,
                    contentPadding: EdgeInsets.symmetric(vertical: 8),
                  ),
                ),
              ),
              
              const SizedBox(height: 16),
              
              GlassContainer(
                padding: const EdgeInsets.all(16),
                child: TextField(
                  controller: _albumUrlController,
                  style: const TextStyle(color: AppTheme.white),
                  decoration: const InputDecoration(
                    hintText: 'URL Gambar Album (opsional)',
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    filled: false,
                    contentPadding: EdgeInsets.symmetric(vertical: 8),
                  ),
                ),
              ),
              
              const SizedBox(height: 16),
              
              GlassContainer(
                padding: const EdgeInsets.all(16),
                child: TextField(
                  controller: _noteController,
                  style: const TextStyle(color: AppTheme.white),
                  decoration: const InputDecoration(
                    hintText: 'Catatan',
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    filled: false,
                    contentPadding: EdgeInsets.all(8),
                  ),
                  maxLines: 8,
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Save Button
              Center(
                child: ElevatedButton.icon(
                  onPressed: _saveJournal,
                  icon: const Icon(Icons.save),
                  label: const Text('Simpan Jurnal'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.vividCyan,
                    foregroundColor: AppTheme.nearBlack,
                    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: KembaliNavBar(
          onHomePressed: () => widget.onNavigate(0),
          onBackPressed: widget.onBackPressed,
          onJournalListPressed: () => widget.onNavigate(2),
        ),
      ),
    );
  }
}