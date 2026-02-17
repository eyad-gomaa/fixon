import 'package:fixon/core/networking/api_service.dart';
import 'package:fixon/core/services/service_locator.dart';
import 'package:fixon/core/widgets/custom_app_bar.dart';
import 'package:fixon/features/shared/auth/data/repos/social_auth_repo.dart';
import 'package:fixon/features/shared/auth/presentation/manager/social_login.dart/social_login_cubit.dart';
import 'package:fixon/features/shared/auth/presentation/view/social/add_phone_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class AddPhoneView extends StatelessWidget {
  const AddPhoneView({super.key, required this.socialLoginCubit});
  final SocialLoginCubit socialLoginCubit;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          SocialLoginCubit(SocialAuthRepo(apiService: getIt<ApiService>())),
      child: Scaffold(
        appBar: CustomAppBar(title: "", ),
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(20.0),
            child: AddPhoneViewBody(socialLoginCubit: socialLoginCubit),
          ),
        ),
      ),
    );
  }
}
