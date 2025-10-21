import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../config/theme.dart';
import '../models/song_journal.dart';
import '../providers/journal_provider.dart';
import '../widgets/aurora_background.dart';
import '../widgets/glass_container.dart';

class EditJournalScreen extends StatefulWidget {
  final SongJournal journal;
  const EditJournalScreen({Key? key, required this.journal}) : super(key: key);

  @override
  State<EditJournalScreen> createState() => _EditJournalScreenState();
}

class _EditJournalScreenState extends State<EditJournalScreen> {
  late final TextEditingController _titleController;
  late final TextEditingController _artistController;
  late final TextEditingController _albumUrlController;
  late final TextEditingController _noteController;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.journal.songTitle);
    _artistController = TextEditingController(text: widget.journal.artist);
    _albumUrlController = TextEditingController(text: widget.journal.albumImageUrl);
    _noteController = TextEditingController(text: widget.journal.note);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _artistController.dispose();
    _albumUrlController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _saveChanges() async {
    if (_titleController.text.isEmpty || _artistController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Judul lagu dan artis harus diisi')),
      );
      return;
    }

    final journalProvider = Provider.of<JournalProvider>(context, listen: false);

    final updated = SongJournal(
      id: widget.journal.id,
      songTitle: _titleController.text,
      artist: _artistController.text,
      albumImageUrl: _albumUrlController.text,
      note: _noteController.text,
      createdAt: widget.journal.createdAt,
    );

    await journalProvider.updateJournal(widget.journal.id, updated);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Perubahan jurnal disimpan')),
      );
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuroraBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text('Edit Jurnal'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Judul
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

              // Artis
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

              // URL Gambar Album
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

              // Catatan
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
                  onPressed: _saveChanges,
                  icon: const Icon(Icons.save),
                  label: const Text('Simpan Perubahan'),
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
      ),
    );
  }
}