import 'package:fixon/core/extensions/context_extension.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/manager/assets_manager/image_manager.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/manager/theme_manager/light_theme.dart';
import 'package:fixon/core/services/service_locator.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:fixon/features/client/home/data/repos/home_repo.dart';
import 'package:fixon/features/client/home/presentation/manager/cubit/home_cubit.dart';
import 'package:fixon/features/client/home/presentation/view/widgets/client_home_app_bar.dart';
import 'package:fixon/features/client/home/presentation/view/widgets/client_home_view_body.dart';
import 'package:fixon/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';

class ClientHome extends StatelessWidget {
  const ClientHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: ClientHomeAppbar(
          userData: context.read<HomeCubit>().state.userData,
        ),
      ),
      body: ClientHomeViewBody(),
    );
  }
}
