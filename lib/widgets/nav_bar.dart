import 'package:flutter/material.dart';
import 'dart:ui';
import '../config/theme.dart';
import 'glass_container.dart';
import 'package:google_fonts/google_fonts.dart';

class NavBar extends StatelessWidget {
  final VoidCallback onMenuPressed;
  
  const NavBar({
    Key? key,
    required this.onMenuPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Logo
          Text(
            'Synk.',
            style: Theme.of(context).textTheme.displayLarge?.copyWith(
              shadows: [
                Shadow(
                  color: AppTheme.vividCyan.withOpacity(0.5),
                  blurRadius: 10,
                ),
              ],
            ),
          ),
          
          // Menu Button
          GestureDetector(
            onTap: onMenuPressed,
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppTheme.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.menu,
                color: AppTheme.white,
                size: 24,
              ),
            ),
          ),
        ],
      ),
    );
  }
}



class NavOverlay extends StatefulWidget {
  final VoidCallback onClose;
  final VoidCallback onHomePressed;
  final VoidCallback onEmotionSearchPressed;
  final VoidCallback onJournalListPressed;

  const NavOverlay({
    Key? key,
    required this.onClose,
    required this.onHomePressed,
    required this.onEmotionSearchPressed,
    required this.onJournalListPressed,
  }) : super(key: key);

  @override
  State<NavOverlay> createState() => _NavOverlayState();
}

class _NavOverlayState extends State<NavOverlay> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 220),
      reverseDuration: const Duration(milliseconds: 180),
    );
    _opacity = CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic);
    _slide = Tween<Offset>(begin: const Offset(0.08, 0), end: Offset.zero)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
    _controller.forward();
  }

  Future<void> _handleClose() async {
    await _controller.reverse();
    widget.onClose();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final double panelMaxWidth = size.width < 420 ? size.width - 48 : 380;

    return Stack(
      children: [
        // Background blur + tap outside to close (fade)
        Positioned.fill(
          child: FadeTransition(
            opacity: _opacity,
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
              child: GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: _handleClose,
                child: Container(
                  color: AppTheme.nearBlack.withOpacity(0.5),
                ),
              ),
            ),
          ),
        ),

        // Centered animated panel (slide + fade)
        Center(
          child: SlideTransition(
            position: _slide,
            child: FadeTransition(
              opacity: _opacity,
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
                constraints: BoxConstraints(maxWidth: panelMaxWidth),
                child: GlassContainer(
                  blur: 16,
                  opacity: 0.18,
                  borderRadius: BorderRadius.circular(20),
                  padding: const EdgeInsets.all(20),
                  child: Material(
                    color: Colors.transparent,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Menu',
                              style: GoogleFonts.montserrat(
                                color: AppTheme.white,
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            _HoverIconButton(
                              onTap: _handleClose,
                              child: const Icon(Icons.close, color: AppTheme.white, size: 20),
                            ),
                          ],
                        ),

                        const SizedBox(height: 16),

                        _HoverMenuItem(
                          icon: Icons.home_rounded,
                          title: 'Home',
                          onTap: widget.onHomePressed,
                        ),
                        const SizedBox(height: 8),

                        _HoverMenuItem(
                          icon: Icons.sentiment_satisfied_alt,
                          title: 'Cari Lagu Berdasarkan Emosi',
                          onTap: widget.onEmotionSearchPressed,
                        ),
                        const SizedBox(height: 8),

                        _HoverMenuItem(
                          icon: Icons.list_alt_rounded,
                          title: 'List Jurnal',
                          onTap: widget.onJournalListPressed,
                        ),

                        const SizedBox(height: 20),

                        Center(
                          child: Text(
                            'Ketuk diluar untuk menutup',
                            style: GoogleFonts.montserrat(
                              color: AppTheme.lightSlateGrey,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _HoverIconButton extends StatefulWidget {
  final VoidCallback onTap;
  final Widget child;
  const _HoverIconButton({Key? key, required this.onTap, required this.child}) : super(key: key);

  @override
  State<_HoverIconButton> createState() => _HoverIconButtonState();
}

class _HoverIconButtonState extends State<_HoverIconButton> {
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
          duration: const Duration(milliseconds: 160),
          curve: Curves.easeOutCubic,
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: AppTheme.white.withOpacity(_hover ? 0.14 : 0.08),
            shape: BoxShape.circle,
          ),
          transform: Matrix4.identity()
            ..scale(_pressed ? 0.95 : 1.0),
          child: Center(child: widget.child),
        ),
      ),
    );
  }
}

class _HoverMenuItem extends StatefulWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  const _HoverMenuItem({Key? key, required this.icon, required this.title, required this.onTap}) : super(key: key);

  @override
  State<_HoverMenuItem> createState() => _HoverMenuItemState();
}

class _HoverMenuItemState extends State<_HoverMenuItem> {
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
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
          decoration: BoxDecoration(
            color: _hover ? AppTheme.white.withOpacity(0.06) : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          transform: Matrix4.identity()
            ..translate(_hover ? 2.0 : 0.0, 0.0)
            ..scale(_pressed ? 0.98 : 1.0),
          child: Row(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                curve: Curves.easeOutCubic,
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: AppTheme.vividCyan.withOpacity(_hover ? 1.0 : 0.9),
                  shape: BoxShape.circle,
                  boxShadow: _hover
                      ? [
                          BoxShadow(
                            color: AppTheme.vividCyan.withOpacity(0.35),
                            blurRadius: 12,
                            spreadRadius: 2,
                          )
                        ]
                      : [],
                ),
                child: Icon(widget.icon, color: AppTheme.nearBlack, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 180),
                  curve: Curves.easeOutCubic,
                  style: GoogleFonts.montserrat(
                    color: _hover ? AppTheme.white : AppTheme.white,
                    fontSize: 16,
                    fontWeight: _hover ? FontWeight.w600 : FontWeight.w500,
                  ),
                  child: Text(widget.title),
                ),
              ),
              AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                curve: Curves.easeOutCubic,
                margin: EdgeInsets.only(left: _hover ? 2 : 0),
                child: const Icon(Icons.chevron_right, color: AppTheme.white, size: 20),
              ),
            ],
          ),
        ),
      ),
    );
  }
}