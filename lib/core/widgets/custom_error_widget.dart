import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/extensions/context_extension.dart';
import 'package:fixon/core/widgets/buttons/primary_button.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:fixon/gen/assets.gen.dart';
import 'package:flutter/material.dart';

class CustomErrorWidget extends StatelessWidget {
  const CustomErrorWidget({
    super.key,
    this.errorTitle,
    this.errorMessage,
    this.onRetry,
  });
  final String? errorTitle;
  final String? errorMessage;
  final Function()? onRetry;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      constraints: BoxConstraints(
        minHeight: MediaQuery.of(context).size.height * 0.5,
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomImage(
              image: Assets.images.logoPng.path,
              height: context.responsiveHeight(120),
            ),
            const SizedBox(height: 16),
            Text(
              errorTitle ?? "errorFetchingData".tr(),
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              errorMessage ?? "anUnknownErrorOccurred".tr(),
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            PrimaryButton(
              text: "retry".tr(),
              onPressed: () {
                if (onRetry != null) {
                  onRetry!();
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
