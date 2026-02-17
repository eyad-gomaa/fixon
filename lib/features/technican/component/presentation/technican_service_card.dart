import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/extensions/navigation_context_extension.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/manager/theme_manager/light_theme.dart';
import 'package:fixon/core/navigation/router_path.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:fixon/features/technican/history/data/models/tech_history_model.dart';
import 'package:fixon/gen/assets.gen.dart';
import 'package:flutter/material.dart';

class TechnicanServiceCard extends StatelessWidget {
  const TechnicanServiceCard({super.key, required this.history});
  final TechHistoryModel history;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.pushNamed(
          RouterPath.technicanServiceView,
          arguments: history.id,
        );
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(color: ColorManager.border),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: ColorManager.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: CustomImage(
                image: history.serviceImage,
                height: 25,
                color: ColorManager.primary,
              ),
            ),
            10.width,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        "${"client".tr()}: ",
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w400,
                          color: ColorManager.secondaryText,
                        ),
                      ),
                      Text(
                        history.userName,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: _buildStatusColor(
                            history.status,
                          ).withValues(alpha: 0.8),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          history.status.tr(),
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                color: ColorManager.secondaryText,
                                fontWeight: FontWeight.w500,
                              ),
                        ),
                      ),
                    ],
                  ),
                  8.height,
                  Text(
                    history.serviceName,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: ColorManager.secondaryText,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  _buildStatusColor(String status) {
    switch (status) {
      case 'pending':
        return Color(0xFFFEF5A0);
      case 'in_progress':
        return Color(0xFFA0E5FE);
      case 'completed':
        return Color(0xFFA0FEA0);
      default:
        return ColorManager.primary;
    }
  }
}
