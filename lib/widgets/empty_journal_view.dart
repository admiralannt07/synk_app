import 'package:flutter/material.dart';
import '../config/theme.dart';

class EmptyJournalView extends StatelessWidget {
  final VoidCallback onAddJournal;
  
  const EmptyJournalView({
    Key? key,
    required this.onAddJournal,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Icon musik
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: AppTheme.vividCyan.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.music_note,
              color: AppTheme.vividCyan,
              size: 40,
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Teks
          Text(
            'Jurnalmu Masih Kosong',
            style: Theme.of(context).textTheme.displayMedium,
          ),
          
          const SizedBox(height: 8),
          
          Text(
            'Mulai dengan menambah jurnal pertama.\nCari lagu di Spotify dan tulis ceritamu.',
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
          
          const SizedBox(height: 24),
          
          // Tombol tambah
          ElevatedButton.icon(
            onPressed: onAddJournal,
            icon: const Icon(Icons.add),
            label: const Text('Tambah Jurnal'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.vividCyan,
              foregroundColor: AppTheme.nearBlack,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
          ),
        ],
      ),
    );
  }
}