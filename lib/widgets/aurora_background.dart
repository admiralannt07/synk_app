import 'package:flutter/material.dart';
import '../config/theme.dart';

class AuroraBackground extends StatelessWidget {
  final Widget child;
  
  const AuroraBackground({
    Key? key,
    required this.child,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: AppTheme.backgroundGradient,
      ),
      child: Stack(
        children: [
          // Aurora effect blobs
          Positioned(
            top: -100,
            right: -100,
            child: _buildAuroraBlob(
              AppTheme.electricMagenta.withOpacity(0.3),
              300,
            ),
          ),
          Positioned(
            bottom: -50,
            left: -100,
            child: _buildAuroraBlob(
              AppTheme.vividCyan.withOpacity(0.2),
              250,
            ),
          ),
          Positioned(
            top: MediaQuery.of(context).size.height * 0.4,
            right: -150,
            child: _buildAuroraBlob(
              AppTheme.deepPurple.withOpacity(0.25),
              280,
            ),
          ),
          // Content
          child,
        ],
      ),
    );
  }

  Widget _buildAuroraBlob(Color color, double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
        boxShadow: [
          BoxShadow(
            color: color,
            blurRadius: 100,
            spreadRadius: 30,
          ),
        ],
      ),
    );
  }
}