import 'package:material_ui/material_ui.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_constants.dart';

/// Reusable 64x64dp corporate emblem badge used on authentication surfaces.
class BrandLogoBadge extends StatelessWidget {
  const BrandLogoBadge({
    super.key,
    this.icon = Icons.account_balance_rounded,
  });

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppSizes.brandIconContainer,
      height: AppSizes.brandIconContainer,
      decoration: BoxDecoration(
        color: AppColors.secondaryNavy,
        borderRadius: BorderRadius.circular(AppRadii.pill),
      ),
      alignment: Alignment.center,
      child: Icon(
        icon,
        size: AppSizes.brandIcon,
        color: AppColors.surfaceCard,
      ),
    );
  }
}
