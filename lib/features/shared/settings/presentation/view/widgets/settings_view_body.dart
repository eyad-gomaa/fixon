import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/constants/keys.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/extensions/navigation_context_extension.dart';
import 'package:fixon/core/local_storage_manager/secure_storage_helper.dart';
import 'package:fixon/core/local_storage_manager/shared_prefrences_helper.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/manager/theme_manager/light_theme.dart';
import 'package:fixon/core/navigation/router_path.dart';
import 'package:fixon/core/services/service_locator.dart';
import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/core/utiles/error_helper.dart';
import 'package:fixon/core/utiles/progress_helper.dart';
import 'package:fixon/core/widgets/buttons/primary_button.dart';
import 'package:fixon/core/widgets/card_decoration.dart';
import 'package:fixon/features/client/home/presentation/manager/cubit/home_cubit.dart';
import 'package:fixon/features/shared/change_password/presentation/manager/profile_cubit/profile_cubit.dart';
import 'package:fixon/features/shared/change_password/presentation/manager/profile_cubit/profile_state.dart';
import 'package:fixon/features/shared/settings/presentation/view/widgets/profile_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';

class SettingsViewBody extends StatelessWidget {
  const SettingsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProfileCubit, ProfileState>(
      listener: (context, state) {
        if (state.deleteAccountStatus == CubitState.loading) {
          ProgressHelper.show();
        } else if (state.deleteAccountStatus == CubitState.error) {
          ProgressHelper.hide();
          ErrorHelper.showErrorDialog(message: state.message ?? '');
        } else if (state.deleteAccountStatus == CubitState.success) {
          ProgressHelper.hide();

          context.pushNamedAndRemoveUntil(
            RouterPath.signInView,
            predicate: (_) => false,
          );
        }
      },
      child: RefreshIndicator(
        onRefresh: () async {
          context.read<HomeCubit>().getUserData();
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),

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

                _buildSettingsCard(
                  context: context,
                  title: "logout".tr(),
                  icon: TablerIcons.logout,
                  iconColor: Colors.red,
                  borderColor: Colors.red,
                  onTap: () {
                    getIt<SharedPrefsHelper>().remove(Keys.userData);
                    getIt<SecureStorageHelper>().remove(Keys.token);
                    getIt<SharedPrefsHelper>().remove(Keys.userType);
                    context.pushNamedAndRemoveUntil(
                      RouterPath.signInView,
                      predicate: (_) => false,
                    );
                  },
                ),
                PrimaryButton(
                  text: "delete_account".tr(),
                  textColor: Colors.white,
                  backgroundColor: Colors.red,
                  onPressed: () {
                    context.read<ProfileCubit>().deleteAccount();
                  },
                ),
                130.height,
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSettingsCard({
    required BuildContext context,
    required String title,
    required IconData icon,
    required Function() onTap,
    Color? iconColor,
    Color? textColor,
    Color? borderColor,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: CardDecoration(
        borderColor: borderColor ?? ColorManager.border,
        child: Row(
          children: [
            Icon(icon, color: iconColor ?? ColorManager.primary),
            8.width,
            Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: textColor),
            ),
          ],
        ),
      ),
    );
  }
}
