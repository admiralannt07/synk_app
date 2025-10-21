import 'package:flutter/material.dart';
import '../config/theme.dart';
import '../models/song_journal.dart';
import 'glass_container.dart';

class JournalCard extends StatefulWidget {
  final SongJournal journal;
  final VoidCallback? onTap;
  final VoidCallback? onEdit;
  final VoidCallback? onShare;
  
  const JournalCard({
    Key? key,
    required this.journal,
    this.onTap,
    this.onEdit,
    this.onShare,
  }) : super(key: key);

  @override
  State<JournalCard> createState() => _JournalCardState();
}

class _JournalCardState extends State<JournalCard> {
  bool _hover = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTapDown: (_) => setState(() => _pressed = true),
        onTapUp: (_) => setState(() => _pressed = false),
        onTapCancel: () => setState(() => _pressed = false),
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOutCubic,
          margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          decoration: BoxDecoration(
            boxShadow: _hover
                ? [
                    BoxShadow(
                      color: AppTheme.vividCyan.withOpacity(0.10),
                      blurRadius: 16,
                      spreadRadius: 2,
                      offset: const Offset(0, 6),
                    )
                  ]
                : [
                    const BoxShadow(
                      color: Colors.transparent,
                    )
                  ],
          ),
          transform: Matrix4.identity()
            ..translate(0.0, _hover ? -2.0 : 0.0)
            ..scale(_pressed ? 0.98 : 1.0),
          child: GlassContainer(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                // Album Cover
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: widget.journal.albumImageUrl.isNotEmpty
                      ? Image.network(
                          widget.journal.albumImageUrl,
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
                        widget.journal.songTitle,
                        style: Theme.of(context).textTheme.displayMedium,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        widget.journal.artist,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: AppTheme.lightSlateGrey,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        widget.journal.note,
                        style: Theme.of(context).textTheme.bodyMedium,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),

                // Actions
                const SizedBox(width: 8),
                _HoverIconAction(
                  icon: Icons.edit_outlined,
                  tooltip: 'Edit',
                  onTap: widget.onEdit,
                ),
                const SizedBox(width: 8),
                _HoverIconAction(
                  icon: Icons.share_outlined,
                  tooltip: 'Bagikan',
                  onTap: widget.onShare,
                ),
              ],
            ),
          ),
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

class _HoverIconAction extends StatefulWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback? onTap;
  const _HoverIconAction({
    Key? key,
    required this.icon,
    required this.tooltip,
    this.onTap,
  }) : super(key: key);

  @override
  State<_HoverIconAction> createState() => _HoverIconActionState();
}

class _HoverIconActionState extends State<_HoverIconAction> {
  bool _hover = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final baseColor = AppTheme.lightSlateGrey;
    final hoverColor = AppTheme.vividCyan;

    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTapDown: (_) => setState(() => _pressed = true),
        onTapUp: (_) => setState(() => _pressed = false),
        onTapCancel: () => setState(() => _pressed = false),
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(8),
            boxShadow: _hover
                ? [
                    BoxShadow(
                      color: hoverColor.withOpacity(0.18),
                      blurRadius: 10,
                      spreadRadius: 1,
                      offset: const Offset(0, 3),
                    )
                  ]
                : [],
          ),
          transform: Matrix4.identity()..scale(_pressed ? 0.95 : (_hover ? 1.05 : 1.0)),
          child: Tooltip(
            message: widget.tooltip,
            child: Icon(
              widget.icon,
              color: _hover ? hoverColor : baseColor,
              size: 22,
            ),
          ),
        ),
      ),
    );
  }
}