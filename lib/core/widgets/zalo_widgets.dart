import 'package:flutter/material.dart';
import 'package:zalo_redesign/core/theme/zalo_colors.dart';

/// Signature Zalo blue-gradient AppBar
class ZaloAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final String? subtitle;
  final List<Widget>? actions;
  final bool showBack;

  const ZaloAppBar({
    super.key,
    required this.title,
    this.subtitle,
    this.actions,
    this.showBack = true,
  });

  @override
  Size get preferredSize => const Size.fromHeight(58);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: ZaloColors.brandGradient),
      child: AppBar(
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: showBack,
        titleSpacing: showBack ? 0 : 16,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 16.5,
                fontWeight: FontWeight.w700,
                color: ZaloColors.white,
              ),
            ),
            if (subtitle != null)
              Text(
                subtitle!,
                style: const TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFFDBEAFE),
                ),
              ),
          ],
        ),
        actions: actions,
      ),
    );
  }
}

/// Zalo Search Bar Header (used on main tabs)
class ZaloSearchAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String hint;
  final VoidCallback? onSearchTap;
  final List<Widget>? actions;

  const ZaloSearchAppBar({
    super.key,
    this.hint = 'Tìm kiếm bạn bè, tin nhắn...',
    this.onSearchTap,
    this.actions,
  });

  @override
  Size get preferredSize => const Size.fromHeight(58);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: ZaloColors.brandGradient),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: Row(
            children: [
              const Icon(Icons.search_rounded, color: ZaloColors.white, size: 22),
              const SizedBox(width: 10),
              Expanded(
                child: GestureDetector(
                  onTap: onSearchTap,
                  child: Text(
                    hint,
                    style: const TextStyle(
                      color: Color(0xFFDBEAFE),
                      fontSize: 14.5,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              if (actions != null) ...actions!,
            ],
          ),
        ),
      ),
    );
  }
}

/// Vibrant circular Avatar with optional green online badge
class ZaloAvatar extends StatelessWidget {
  final String initials;
  final Color color;
  final double size;
  final bool online;

  const ZaloAvatar({
    super.key,
    required this.initials,
    required this.color,
    this.size = 46,
    this.online = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        children: [
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Text(
              initials,
              style: TextStyle(
                color: ZaloColors.white,
                fontWeight: FontWeight.w700,
                fontSize: size * 0.34,
              ),
            ),
          ),
          if (online)
            Positioned(
              right: 0,
              bottom: 0,
              child: Container(
                width: size * 0.28,
                height: size * 0.28,
                decoration: BoxDecoration(
                  color: ZaloColors.online,
                  shape: BoxShape.circle,
                  border: Border.all(color: ZaloColors.white, width: 2),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Pill Primary / Secondary / Danger Button
class ZaloButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool secondary;
  final bool danger;
  final IconData? icon;

  const ZaloButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.secondary = false,
    this.danger = false,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final bg = danger
        ? ZaloColors.danger
        : secondary
            ? ZaloColors.brandSoft
            : ZaloColors.primary;
    final fg = danger
        ? ZaloColors.white
        : secondary
            ? ZaloColors.primary
            : ZaloColors.white;

    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: bg,
          foregroundColor: fg,
          elevation: secondary ? 0 : 1,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 18),
              const SizedBox(width: 8),
            ],
            Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14.5),
            ),
          ],
        ),
      ),
    );
  }
}

/// Clean Zalo Rounded Input
class ZaloInput extends StatelessWidget {
  final String label;
  final String hint;
  final TextEditingController? controller;
  final bool obscureText;
  final IconData? prefixIcon;
  final ValueChanged<String>? onChanged;

  const ZaloInput({
    super.key,
    required this.label,
    required this.hint,
    this.controller,
    this.obscureText = false,
    this.prefixIcon,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label.isNotEmpty) ...[
          Text(
            label,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.white70 : ZaloColors.textSecondary,
            ),
          ),
          const SizedBox(height: 6),
        ],
        TextField(
          controller: controller,
          obscureText: obscureText,
          onChanged: onChanged,
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: prefixIcon != null ? Icon(prefixIcon, size: 20) : null,
            filled: true,
            fillColor: isDark ? ZaloColors.darkSurface : ZaloColors.bgCanvas,
            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: isDark ? ZaloColors.darkBorder : ZaloColors.border),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: isDark ? ZaloColors.darkBorder : ZaloColors.border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: ZaloColors.primary, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }
}

/// Soft Elevated Card
class ZaloCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color? color;
  final VoidCallback? onTap;

  const ZaloCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(14),
    this.color,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final box = Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: color ?? (isDark ? ZaloColors.darkSurface : ZaloColors.white),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isDark ? ZaloColors.darkBorder : ZaloColors.border,
        ),
      ),
      child: child,
    );
    if (onTap == null) return box;
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: box,
    );
  }
}

/// Section Header label
class ZaloSectionTitle extends StatelessWidget {
  final String text;
  const ZaloSectionTitle(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 6),
      child: Text(
        text.toUpperCase(),
        style: const TextStyle(
          fontSize: 11.5,
          fontWeight: FontWeight.w700,
          color: ZaloColors.primary,
          letterSpacing: 0.4,
        ),
      ),
    );
  }
}

/// Clean Navigation Setting Row
class ZaloNavTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String? subtitle;
  final String? trailingText;
  final Color? trailingColor;
  final VoidCallback? onTap;

  const ZaloNavTile({
    super.key,
    required this.icon,
    this.iconColor = ZaloColors.primary,
    required this.title,
    this.subtitle,
    this.trailingText,
    this.trailingColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: ZaloCard(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        onTap: onTap,
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: ZaloColors.alpha(iconColor, 0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: iconColor, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13.5),
                  ),
                  if (subtitle != null)
                    Text(
                      subtitle!,
                      style: const TextStyle(fontSize: 11.5, color: ZaloColors.textSecondary),
                    ),
                ],
              ),
            ),
            if (trailingText != null)
              Padding(
                padding: const EdgeInsets.only(right: 4),
                child: Text(
                  trailingText!,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: trailingColor ?? ZaloColors.textSecondary,
                  ),
                ),
              ),
            const Icon(Icons.chevron_right_rounded, color: ZaloColors.textMuted, size: 20),
          ],
        ),
      ),
    );
  }
}

/// Gradient Placeholder Visual Tile (Albums, Stories, Media)
class ZaloMediaTile extends StatelessWidget {
  final Color startColor;
  final Color endColor;
  final String label;
  final IconData? icon;
  final double height;
  final VoidCallback? onTap;

  const ZaloMediaTile({
    super.key,
    required this.startColor,
    required this.endColor,
    required this.label,
    this.icon,
    this.height = 140,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [startColor, endColor],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (icon != null)
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: ZaloColors.alpha(ZaloColors.white, 0.22),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: ZaloColors.white, size: 18),
              )
            else
              const SizedBox.shrink(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: ZaloColors.alpha(ZaloColors.darkBg, 0.45),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                label,
                style: const TextStyle(
                  color: ZaloColors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
