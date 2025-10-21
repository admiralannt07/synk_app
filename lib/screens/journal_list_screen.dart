import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../config/theme.dart';
import '../providers/journal_provider.dart';
import '../widgets/aurora_background.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/empty_journal_view.dart';
import '../widgets/journal_card.dart';
import '../widgets/nav_bar.dart';
import '../widgets/glass_container.dart';
import 'package:share_plus/share_plus.dart';
import 'edit_journal_screen.dart';
import '../models/song_journal.dart';

class JournalListScreen extends StatefulWidget {
  final Function(int) onNavigate;
  
  const JournalListScreen({
    Key? key,
    required this.onNavigate,
  }) : super(key: key);

  @override
  State<JournalListScreen> createState() => _JournalListScreenState();
}

class _JournalListScreenState extends State<JournalListScreen> {
  bool _showNavOverlay = false;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final journalProvider = Provider.of<JournalProvider>(context);
    
    // Filter jurnal berdasarkan pencarian
    final filteredJournals = _searchQuery.isEmpty
        ? journalProvider.journals
        : journalProvider.journals.where((journal) {
            return journal.songTitle.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                journal.artist.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                journal.note.toLowerCase().contains(_searchQuery.toLowerCase());
          }).toList();
    
    return AuroraBackground(
      child: Stack(
        children: [
          Scaffold(
            backgroundColor: Colors.transparent,
            body: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Navbar
                  NavBar(
                    onMenuPressed: () {
                      setState(() {
                        _showNavOverlay = true;
                      });
                    },
                  ),
                  
                  // Title
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                    child: Text(
                      'List Jurnal',
                      style: GoogleFonts.montserrat(
                        color: AppTheme.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  
                  // Search Bar
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    child: GlassContainer(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      child: TextField(
                        controller: _searchController,
                        style: GoogleFonts.montserrat(color: AppTheme.white),
                        decoration: InputDecoration(
                          hintText: 'Cari jurnal...',
                          filled: false,
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(vertical: 8),
                          prefixIcon: const Icon(Icons.search, color: AppTheme.lightSlateGrey),
                          suffixIcon: _searchQuery.isNotEmpty
                              ? IconButton(
                                  icon: const Icon(Icons.clear, color: AppTheme.lightSlateGrey),
                                  onPressed: () {
                                    _searchController.clear();
                                    setState(() {
                                      _searchQuery = '';
                                    });
                                  },
                                )
                              : null,
                        ),
                        onChanged: (value) {
                          setState(() {
                            _searchQuery = value;
                          });
                        },
                      ),
                    ),
                  ),
                  
                  // Journal List or Empty View
                  Expanded(
                    child: journalProvider.isLoading
                        ? const Center(child: CircularProgressIndicator(color: AppTheme.vividCyan))
                        : journalProvider.isEmpty
                            ? EmptyJournalView(
                                onAddJournal: () => widget.onNavigate(1),
                              )
                            : filteredJournals.isEmpty
                                ? Center(
                                    child: Text(
                                      'Tidak ada jurnal yang cocok dengan pencarian',
                                      style: GoogleFonts.montserrat(color: AppTheme.lightSlateGrey),
                                    ),
                                  )
                                : ListView.builder(
                                    padding: const EdgeInsets.only(bottom: 100),
                                    itemCount: filteredJournals.length,
                                    itemBuilder: (context, index) {
                                      final journal = filteredJournals[index];
                                      return Dismissible(
                                        key: Key(journal.id),
                                        background: Container(
                                          color: Colors.red.withOpacity(0.7),
                                          alignment: Alignment.centerRight,
                                          padding: const EdgeInsets.only(right: 20),
                                          child: const Icon(
                                            Icons.delete,
                                            color: Colors.white,
                                          ),
                                        ),
                                        direction: DismissDirection.endToStart,
                                        confirmDismiss: (direction) async {
                                          return await showDialog(
                                            context: context,
                                            builder: (context) => AlertDialog(
                                              backgroundColor: AppTheme.darkSapphire,
                                              title: const Text(
                                                'Hapus Jurnal',
                                                style: TextStyle(color: AppTheme.white),
                                              ),
                                              content: Text(
                                                'Apakah kamu yakin ingin menghapus jurnal "${journal.songTitle}"?',
                                                style: const TextStyle(color: AppTheme.lightSlateGrey),
                                              ),
                                              actions: [
                                                TextButton(
                                                  onPressed: () => Navigator.of(context).pop(false),
                                                  child: const Text(
                                                    'Batal',
                                                    style: TextStyle(color: AppTheme.lightSlateGrey),
                                                  ),
                                                ),
                                                TextButton(
                                                  onPressed: () => Navigator.of(context).pop(true),
                                                  child: const Text(
                                                    'Hapus',
                                                    style: TextStyle(color: Colors.red),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                        onDismissed: (direction) {
                                          Provider.of<JournalProvider>(context, listen: false)
                                              .deleteJournal(journal.id);
                                          ScaffoldMessenger.of(context).showSnackBar(
                                            SnackBar(
                                              content: Text('Jurnal "${journal.songTitle}" telah dihapus'),
                                              backgroundColor: AppTheme.darkSapphire,
                                            ),
                                          );
                                        },
                                        child: JournalCard(
                                          journal: journal,
                                          onTap: () {
                                            // TODO: Implementasi detail jurnal
                                          },
                                          onEdit: () {
                                            Navigator.of(context).push(
                                              MaterialPageRoute(
                                                builder: (_) => EditJournalScreen(journal: journal),
                                              ),
                                            );
                                          },
                                          onShare: () {
                                            final caption = _buildShareCaption(journal);
                                            Share.share(caption);
                                          },
                                        ),
                                      );
                                    },
                                  ),
                  ),
                ],
              ),
            ),
            bottomNavigationBar: BottomNavBar(
              currentIndex: 2,
              onTap: widget.onNavigate,
            ),
          ),
          
          // Nav Overlay
          if (_showNavOverlay)
            Positioned.fill(
              child: NavOverlay(
                onClose: () {
                  setState(() {
                    _showNavOverlay = false;
                  });
                },
                onHomePressed: () {
                  setState(() {
                    _showNavOverlay = false;
                  });
                  widget.onNavigate(0);
                },
                onEmotionSearchPressed: () {
                  setState(() {
                    _showNavOverlay = false;
                  });
                  widget.onNavigate(1);
                },
                onJournalListPressed: () {
                  setState(() {
                    _showNavOverlay = false;
                  });
                },
              ),
            ),
        ],
      ),
    );
  }
}

// Tambahkan helper caption di bawah class _JournalListScreenState
String _buildShareCaption(SongJournal journal) {
  final title = journal.songTitle;
  final artist = journal.artist;
  final note = journal.note;
  return [
    if (note.isNotEmpty) note,
    '',
    '#NowPlaying $title — $artist',
  ].join('\n');
}