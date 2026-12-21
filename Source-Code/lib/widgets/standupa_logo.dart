import 'package:material_ui/material_ui.dart';
import '../core/theme/app_theme.dart';

class StandUpaLogo extends StatelessWidget {
  final double size;
  final bool showBorder;

  const StandUpaLogo({
    super.key,
    this.size = 84,
    this.showBorder = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: AppTheme.brandGradient,
        borderRadius: BorderRadius.circular(size * 0.28),
        border: showBorder
            ? Border.all(
                color: Colors.white.withValues(alpha: 0.35),
                width: 2,
              )
            : null,
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryBlue.withValues(alpha: 0.28),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(
            Icons.shield_rounded,
            size: size * 0.56,
            color: Colors.white.withValues(alpha: 0.94),
          ),
          Icon(
            Icons.arrow_upward_rounded,
            size: size * 0.28,
            color: AppTheme.primaryBlue,
          ),
        ],
      ),
    );
  }
}
