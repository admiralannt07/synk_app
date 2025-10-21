import 'package:flutter/material.dart';
import '../config/theme.dart';
import 'glass_container.dart';
import 'package:google_fonts/google_fonts.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;
  
  const BottomNavBar({
    Key? key,
    required this.currentIndex,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      borderRadius: BorderRadius.circular(30),
      opacity: 0.15,
      child: Container(
        height: 70,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(
              context,
              icon: Icons.home_rounded,
              label: 'Home',
              index: 0,
            ),
            _buildAddButton(context),
            _buildNavItem(
              context,
              icon: Icons.list_alt_rounded,
              label: 'List Jurnal',
              index: 2,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required int index,
  }) {
    final isSelected = currentIndex == index;
    
    return _HoverNavItem(
      icon: icon,
      label: label,
      isSelected: isSelected,
      onTap: () => onTap(index),
    );
  }

  Widget _buildAddButton(BuildContext context) {
    final isSelected = currentIndex == 1;
    
    return _HoverAddButton(
      isSelected: isSelected,
      onTap: () => onTap(1),
    );
  }
}

class KembaliNavBar extends StatelessWidget {
  final VoidCallback onHomePressed;
  final VoidCallback onBackPressed;
  final VoidCallback onJournalListPressed;
  
  const KembaliNavBar({
    Key? key,
    required this.onHomePressed,
    required this.onBackPressed,
    required this.onJournalListPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      borderRadius: BorderRadius.circular(30),
      opacity: 0.15,
      child: Container(
        height: 70,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(
              icon: Icons.home_rounded,
              label: 'Home',
              onTap: onHomePressed,
            ),
            _buildBackButton(),
            _buildNavItem(
              icon: Icons.list_alt_rounded,
              label: 'List Jurnal',
              onTap: onJournalListPressed,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return _HoverSimpleNavItem(
      icon: icon,
      label: label,
      onTap: onTap,
    );
  }

  Widget _buildBackButton() {
    return _HoverBackButton(
      onTap: onBackPressed,
    );
  }
}

class _HoverNavItem extends StatefulWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  const _HoverNavItem({Key? key, required this.icon, required this.label, required this.isSelected, required this.onTap}) : super(key: key);

  @override
  State<_HoverNavItem> createState() => _HoverNavItemState();
}

class _HoverNavItemState extends State<_HoverNavItem> {
  bool _hover = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final Color baseColor = widget.isSelected ? AppTheme.vividCyan : AppTheme.lightSlateGrey;
    final Color hoverColor = widget.isSelected ? AppTheme.vividCyan : AppTheme.white;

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
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          transform: Matrix4.identity()..scale(_pressed ? 0.96 : 1.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                widget.icon,
                color: _hover ? hoverColor : baseColor,
                size: 24,
              ),
              const SizedBox(height: 4),
              Text(
                widget.label,
                style: GoogleFonts.montserrat(
                  color: _hover ? hoverColor : baseColor,
                  fontSize: 12,
                  fontWeight: widget.isSelected ? FontWeight.w600 : FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HoverAddButton extends StatefulWidget {
  final bool isSelected;
  final VoidCallback onTap;
  const _HoverAddButton({Key? key, required this.isSelected, required this.onTap}) : super(key: key);

  @override
  State<_HoverAddButton> createState() => _HoverAddButtonState();
}

class _HoverAddButtonState extends State<_HoverAddButton> {
  bool _hover = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final Color baseColor = widget.isSelected ? AppTheme.vividCyan : AppTheme.vividCyan.withOpacity(0.85);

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
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: baseColor,
            shape: BoxShape.circle,
            boxShadow: _hover
                ? [
                    BoxShadow(
                      color: AppTheme.vividCyan.withOpacity(0.35),
                      blurRadius: 12,
                      spreadRadius: 2,
                    )
                  ]
                : [
                    BoxShadow(
                      color: AppTheme.vividCyan.withOpacity(0.28),
                      blurRadius: 10,
                      spreadRadius: 2,
                    )
                  ],
          ),
          transform: Matrix4.identity()..scale(_pressed ? 0.95 : (_hover ? 1.06 : 1.0)),
          child: const Icon(
            Icons.add,
            color: AppTheme.nearBlack,
            size: 30,
          ),
        ),
      ),
    );
  }
}

class _HoverSimpleNavItem extends StatefulWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _HoverSimpleNavItem({Key? key, required this.icon, required this.label, required this.onTap}) : super(key: key);

  @override
  State<_HoverSimpleNavItem> createState() => _HoverSimpleNavItemState();
}

class _HoverSimpleNavItemState extends State<_HoverSimpleNavItem> {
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
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          transform: Matrix4.identity()..scale(_pressed ? 0.96 : 1.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                widget.icon,
                color: _hover ? AppTheme.white : AppTheme.lightSlateGrey,
                size: 24,
              ),
              const SizedBox(height: 4),
              Text(
                widget.label,
                style: GoogleFonts.montserrat(
                  color: _hover ? AppTheme.white : AppTheme.lightSlateGrey,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HoverBackButton extends StatefulWidget {
  final VoidCallback onTap;
  const _HoverBackButton({Key? key, required this.onTap}) : super(key: key);

  @override
  State<_HoverBackButton> createState() => _HoverBackButtonState();
}

class _HoverBackButtonState extends State<_HoverBackButton> {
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
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: AppTheme.vividCyan.withOpacity(0.85),
            shape: BoxShape.circle,
            boxShadow: _hover
                ? [
                    BoxShadow(
                      color: AppTheme.vividCyan.withOpacity(0.35),
                      blurRadius: 12,
                      spreadRadius: 2,
                    )
                  ]
                : [
                    BoxShadow(
                      color: AppTheme.vividCyan.withOpacity(0.28),
                      blurRadius: 10,
                      spreadRadius: 2,
                    )
                  ],
          ),
          transform: Matrix4.identity()..scale(_pressed ? 0.95 : (_hover ? 1.06 : 1.0)),
          child: const Icon(
            Icons.keyboard_backspace,
            color: AppTheme.nearBlack,
            size: 30,
          ),
        ),
      ),
    );
  }
}