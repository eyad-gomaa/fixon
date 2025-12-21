import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/extensions/navigation_context_extension.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/manager/theme_manager/light_theme.dart';
import 'package:fixon/core/navigation/router_path.dart';
import 'package:fixon/core/widgets/card_decoration.dart';
import 'package:fixon/features/shared/settings/presentation/view/widgets/profile_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';

class SettingsViewBody extends StatelessWidget {
  const SettingsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          spacing: 12,
          children: [
            ProfileCard(),
            _buildSettingsCard(
              context: context,
              title: "change_password".tr(),
              icon: TablerIcons.lock,
              onTap: () {
                context.pushNamed(RouterPath.changePasswordView);
              },
            ),
            _buildSettingsCard(
              context: context,
              title: "notifications".tr(),
              icon: TablerIcons.notification,
              onTap: () {
                context.pushNamed(RouterPath.notificationsView);
              },
            ),
            _buildSettingsCard(
              context: context,
              title: "language".tr(),
              icon: TablerIcons.language,
              onTap: () {
                context.pushNamed(RouterPath.changeLanguageView);
              },
            ),
            _buildSettingsCard(
              context: context,
              title: "privacy_policy".tr(),
              icon: TablerIcons.shield,
              onTap: () {},
            ),
            _buildSettingsCard(
              context: context,
              title: "terms_and_conditions".tr(),
              icon: TablerIcons.list,
              onTap: () {},
            ),
            _buildSettingsCard(
              context: context,
              title: "contact_us".tr(),
              icon: TablerIcons.mail,
              onTap: () {
                context.pushNamed(RouterPath.contactUsView);
              },
            ),
            _buildSettingsCard(
              context: context,
              title: "contact_by_phone".tr(),
              icon: TablerIcons.phone_call,
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsCard({
    required BuildContext context,
    required String title,
    required IconData icon,
    required Function() onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: CardDecoration(
        child: Row(
          children: [
            Icon(icon, color: ColorManager.primary),
            8.width,
            Text(title, style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}
