import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../config/theme.dart';
import '../providers/journal_provider.dart';
import '../widgets/aurora_background.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/empty_journal_view.dart';
import '../widgets/glass_container.dart';
import '../widgets/journal_card.dart';
import '../widgets/nav_bar.dart';

class HomeScreen extends StatefulWidget {
  final Function(int) onNavigate;
  final Function() onEmotionSearchPressed;
  
  const HomeScreen({
    Key? key,
    required this.onNavigate,
    required this.onEmotionSearchPressed,
  }) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _showNavOverlay = false;
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final journalProvider = Provider.of<JournalProvider>(context);
    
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
                  
                  // Search and Emotion Button
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                    child: Column(
                      children: [
                        // Search Bar
                        GlassContainer(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                          child: TextField(
                            controller: _searchController,
                            style: const TextStyle(color: AppTheme.white),
                            decoration: const InputDecoration(
                              hintText: 'Search Lagu/Jurnal...',
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              filled: false,
                              contentPadding: EdgeInsets.symmetric(vertical: 8),
                              icon: Icon(Icons.search, color: AppTheme.lightSlateGrey),
                            ),
                          ),
                        ),
                        
                        const SizedBox(height: 16),
                        
                        // Emotion Search Button
                        GestureDetector(
                          onTap: widget.onEmotionSearchPressed,
                          child: GlassContainer(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            child: Row(
                              children: [
                                Container(
                                  width: 36,
                                  height: 36,
                                  decoration: const BoxDecoration(
                                    color: AppTheme.vividCyan,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.emoji_emotions,
                                    color: AppTheme.nearBlack,
                                    size: 20,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                const Text(
                                  'Cari Lagu berdasarkan emosi',
                                  style: TextStyle(
                                    color: AppTheme.white,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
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
                            : ListView.builder(
                                padding: const EdgeInsets.only(bottom: 100),
                                itemCount: journalProvider.journals.length > 4
                                    ? 4
                                    : journalProvider.journals.length,
                                itemBuilder: (context, index) {
                                  final journal = journalProvider.journals[index];
                                  return JournalCard(
                                    journal: journal,
                                    onTap: () {
                                      // TODO: Implementasi detail jurnal
                                    },
                                  );
                                },
                              ),
                  ),
                ],
              ),
            ),
            bottomNavigationBar: BottomNavBar(
              currentIndex: 0,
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
                },
                onEmotionSearchPressed: () {
                  setState(() {
                    _showNavOverlay = false;
                  });
                  widget.onEmotionSearchPressed();
                },
                onJournalListPressed: () {
                  setState(() {
                    _showNavOverlay = false;
                  });
                  widget.onNavigate(2);
                },
              ),
            ),
        ],
      ),
    );
  }
}