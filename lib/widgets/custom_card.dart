import 'package:flutter/material.dart';

class CustomCard extends StatefulWidget {
  final Widget? child;

  // Untuk LIST ITEM
  final IconData? leadingIcon;
  final String? title;
  final String? subtitle;
  final bool showArrow;

  // Style
  final double borderRadius;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry margin;
  final Color? color;
  final List<Color>? gradientColors;
  final bool glass;
  final bool enableShadow;

  // Interaction
  final VoidCallback? onTap;

  const CustomCard({
    super.key,
    this.child,
    this.leadingIcon,
    this.title,
    this.subtitle,
    this.showArrow = false,
    this.borderRadius = 18,
    this.padding = const EdgeInsets.all(16),
    this.margin = const EdgeInsets.only(bottom: 16),
    this.color,
    this.gradientColors,
    this.glass = false,
    this.enableShadow = true,
    this.onTap,
  });

  @override
  State<CustomCard> createState() => _CustomCardState();
}

class _CustomCardState extends State<CustomCard> {
  double scale = 1.0;

  void _onTapDown(TapDownDetails d) {
    setState(() => scale = 0.97);
  }

  void _onTapUp(TapUpDetails d) {
    setState(() => scale = 1.0);
  }

  void _onTapCancel() {
    setState(() => scale = 1.0);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: scale,
      duration: const Duration(milliseconds: 150),
      child: _buildCard(),
    );
  }

  Widget _buildCard() {
    return Container(
      margin: widget.margin,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(widget.borderRadius),
        color: widget.glass
            ? Colors.white.withOpacity(0.15)
            : widget.gradientColors != null
                ? null
                : widget.color ?? Colors.white,
        gradient: widget.gradientColors != null
            ? LinearGradient(colors: widget.gradientColors!)
            : null,
        boxShadow: widget.enableShadow
            ? [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 12,
                  offset: const Offset(0, 3),
                ),
              ]
            : [],
        border: widget.glass
            ? Border.all(color: Colors.white.withOpacity(0.3), width: 1.2)
            : null,
        backgroundBlendMode:
            widget.glass ? BlendMode.overlay : BlendMode.srcOver,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(widget.borderRadius),
          onTap: widget.onTap,
          onTapDown: _onTapDown,
          onTapUp: _onTapUp,
          onTapCancel: _onTapCancel,
          child: Padding(
            padding: widget.padding,
            child: widget.child ?? _buildListItem(),
          ),
        ),
      ),
    );
  }

  // LIST ITEM BUILDER
  Widget _buildListItem() {
    return Row(
      children: [
        if (widget.leadingIcon != null)
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              widget.leadingIcon!,
              color: Colors.blue,
              size: 24,
            ),
          ),

        if (widget.leadingIcon != null) const SizedBox(width: 14),

        // Title & Subtitle
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (widget.title != null)
                Text(
                  widget.title!,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              if (widget.subtitle != null) ...[
                const SizedBox(height: 3),
                Text(
                  widget.subtitle!,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey.shade600,
                  ),
                ),
              ]
            ],
          ),
        ),

        if (widget.showArrow)
          const Icon(Icons.chevron_right, color: Colors.grey),
      ],
    );
  }
}
