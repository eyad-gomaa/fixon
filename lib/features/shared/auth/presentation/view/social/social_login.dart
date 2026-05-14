import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fixon/core/constants/keys.dart';
import 'package:fixon/core/extensions/navigation_context_extension.dart';
import 'package:fixon/core/local_storage_manager/secure_storage_helper.dart';
import 'package:fixon/core/local_storage_manager/shared_prefrences_helper.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/navigation/router_path.dart';
import 'package:fixon/core/networking/api_service.dart';
import 'package:fixon/core/services/service_locator.dart';
import 'package:fixon/core/utiles/cubit/base_bloc_consumer.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:fixon/features/shared/auth/data/models/otp_view_arguments.dart';
import 'package:fixon/features/shared/auth/data/repos/social_auth_repo.dart';
import 'package:fixon/features/shared/auth/presentation/manager/social_login.dart/social_login_cubit.dart';
import 'package:fixon/features/shared/auth/presentation/manager/social_login.dart/social_login_state.dart';

class SocialLogin extends StatelessWidget {
  const SocialLogin({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          SocialLoginCubit(SocialAuthRepo(apiService: getIt<ApiService>())),
      child: _SocialLoginContent(),
    );
  }
}

class _SocialLoginContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BaseBlocConsumer<SocialLoginCubit, SocialLoginState>(
      onSuccess: (state) async {
        bool isVerified = state.signInModel?.isVerified ?? false;
        bool hasPhone = state.signInModel?.user.phone != null;
        UserType userType = state.signInModel?.user.type ?? UserType.client;
        if (isVerified && hasPhone) {
          await getIt<SecureStorageHelper>().setString(
            Keys.token,
            state.signInModel?.token ?? '',
          );
          getIt<SharedPrefsHelper>().setBool(Keys.isGuest, false);

          await getIt<ApiService>().updateHeaders();
          if (userType == UserType.client) {
            context.pushNamedAndRemoveUntil(
              RouterPath.clientBottomNavBar,
              predicate: (_) => false,
            );
          } else {
            context.pushNamedAndRemoveUntil(
              RouterPath.technicanBottomNavBar,
              predicate: (_) => false,
            );
          }
        } else if (!isVerified && !hasPhone) {
          final cubit = context.read<SocialLoginCubit>();
          context.pushNamed(RouterPath.addPhoneView, arguments: cubit);
        } else if (!isVerified && hasPhone) {
          context.pushNamed(
            RouterPath.oOtpView,
            arguments: OtpViewArguments(
              type: OtpViewType.verifyPhone,
              phone: state.signInModel?.user.phone ?? '',
            ),
          );
        }
      },
      builder: (context, state) {
        return Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Divider(
                    indent: 20,
                    endIndent: 20,
                    color: ColorManager.subText,
                  ),
                ),
                Text(
                  "or".tr(),
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall?.copyWith(color: ColorManager.subText),
                ),
                Expanded(
                  child: Divider(
                    indent: 20,
                    endIndent: 20,
                    color: ColorManager.subText,
                  ),
                ),
              ],
            ),
            24.height,
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GoogleSignUp(),
                if (Platform.isIOS) ...[12.width, AppleSignUp()],
              ],
            ),
          ],
        );
      },
    );
  }
}

class GoogleSignUp extends StatelessWidget {
  const GoogleSignUp({super.key});
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 56,
      child: GestureDetector(
        onTap: () {
          context.read<SocialLoginCubit>().signInWithGoogle();
        },
        child: Container(
          decoration: BoxDecoration(
            color: ColorManager.white,
            borderRadius: BorderRadius.circular(8),
          ),
          padding: EdgeInsets.symmetric(vertical: 12),
          child: CustomImage(
            image: Assets.images.google.path,
            height: 24,
            width: 24,
            fit: BoxFit.scaleDown,
          ),
        ),
      ),
    );
  }
}

class AppleSignUp extends StatelessWidget {
  const AppleSignUp({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 56,
      child: GestureDetector(
        onTap: () {
          context.read<SocialLoginCubit>().signInWithApple();
        },
        child: Container(
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(8),
          ),
          padding: EdgeInsets.symmetric(vertical: 12),
          child: CustomImage(
            image: Assets.images.apple.path,
            height: 24,
            width: 24,
            fit: BoxFit.scaleDown,
          ),
        ),
      ),
    );
  }
}
