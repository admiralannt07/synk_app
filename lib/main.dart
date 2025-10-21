import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'config/theme.dart';
import 'providers/journal_provider.dart';
import 'screens/home_screen.dart';
import 'screens/add_journal_screen.dart';
import 'screens/journal_list_screen.dart';
import 'screens/emotion_search_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Set orientasi portrait only
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  
  // Set status bar transparan
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => JournalProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Synk.',
        theme: AppTheme.theme,
        home: const SynkApp(),
      ),
    );
  }
}

class SynkApp extends StatefulWidget {
  const SynkApp({super.key});

  @override
  State<SynkApp> createState() => _SynkAppState();
}

class _SynkAppState extends State<SynkApp> {
  int _currentIndex = 0;
  bool _showEmotionSearch = false;

  @override
  void initState() {
    super.initState();
    // Inisialisasi provider
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<JournalProvider>(context, listen: false).initialize();
    });
  }

  void _navigate(int index) {
    setState(() {
      _currentIndex = index;
      _showEmotionSearch = false;
    });
  }

  void _showEmotionSearchScreen() {
    setState(() {
      _showEmotionSearch = true;
    });
  }

  void _hideEmotionSearchScreen() {
    setState(() {
      _showEmotionSearch = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Tampilkan halaman berdasarkan index atau kondisi khusus
    if (_showEmotionSearch) {
      return EmotionSearchScreen(
        onBackPressed: _hideEmotionSearchScreen,
        onNavigate: _navigate,
      );
    }

    switch (_currentIndex) {
      case 0:
        return HomeScreen(
          onNavigate: _navigate,
          onEmotionSearchPressed: _showEmotionSearchScreen,
        );
      case 1:
        return AddJournalScreen(
          onBackPressed: () => _navigate(0),
          onNavigate: _navigate,
        );
      case 2:
        return JournalListScreen(
          onNavigate: _navigate,
        );
      default:
        return HomeScreen(
          onNavigate: _navigate,
          onEmotionSearchPressed: _showEmotionSearchScreen,
        );
    }
  }
}