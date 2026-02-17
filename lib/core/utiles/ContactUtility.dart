import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:fixon/core/extensions/gap_extension.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/utiles/toast_helper.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:whatsapp_unilink/whatsapp_unilink.dart' as whatsapp;

class ContactUtility {
  final String? phoneNumber;
  final String? emailAddress;
  final String? whatsappNumber;
  final String? liveChatUrl;
  final Function()? onCall;
  final String? hintText;

  ContactUtility({
    this.phoneNumber,
    this.emailAddress,
    this.onCall,
    this.whatsappNumber,
    this.liveChatUrl,
    this.hintText,
  });

  /// Shows the bottom sheet with the contact options (Call, WhatsApp, Email, Live Chat)
  void showContactOptions(BuildContext context, {String? message}) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'howDoYouWantToContact'.tr(),
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            if (hintText != null) ...[
              10.height,
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.blue.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.blue.withValues(alpha: 0.5)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.support_agent, color: Colors.blue),
                    10.width,
                    Expanded(
                      child: Text(
                        hintText!,
                        style: Theme.of(
                          context,
                        ).textTheme.bodyMedium?.copyWith(color: Colors.blue),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 16),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (phoneNumber != null) ...[
                  _buildIconButton(
                    context,
                    Icons.phone,
                    'makeACall'.tr(),
                    makePhoneCall,
                  ),
                  10.height,
                ],
                if (phoneNumber != null || whatsappNumber != null) ...[
                  _buildIconButton(
                    context,
                    Icons.chat,
                    'sendAMessageOnWhatsapp'.tr(),
                    () {
                      openWhatsApp(context, message: message);
                    },
                  ),
                  10.height,
                ],
                if (emailAddress != null) ...[
                  _buildIconButton(
                    context,
                    Icons.email,
                    'sendAnEmail'.tr(),
                    _sendEmail,
                  ),
                  10.height,
                ],
                if (liveChatUrl != null) ...[
                  _buildIconButton(
                    context,
                    Icons.support_agent,
                    'startALiveChat'.tr(),
                    _startLiveChat,
                  ),
                ],
              ],
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  /// Builds a reusable icon button for the contact options
  Widget _buildIconButton(
    BuildContext context,
    IconData icon,
    String label,
    VoidCallback onPressed,
  ) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.grey.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Icon(icon, size: 30),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Launches the phone dialer with the given phone number
  void makePhoneCall() async {
    final uri = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
      if (onCall != null) {
        onCall!();
      }
    } else {
      _showError('couldNotMakeTheCall'.tr());
    }
  }

  /// Opens WhatsApp with the phone number
  void openWhatsApp(BuildContext context, {String? message}) async {
    final link = whatsapp.WhatsAppUnilink(
      phoneNumber: whatsappNumber ?? phoneNumber ?? "",
      text: message ?? "",
    );
    try {
      final uri = Uri.parse(link.toString());
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        _showError('couldNotOpenWhatsApp'.tr());
      }
    } catch (e) {
      _showError('couldNotOpenWhatsApp'.tr());
    }
  }

  /// Launches the default email app with the email address
  void _sendEmail() async {
    final uri = Uri(
      scheme: 'mailto',
      path: emailAddress?.trim(),
      queryParameters: {'subject': 'Hello'},
    );
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      _showError('couldNotSendTheEmail'.tr());
    }
  }

  /// Shows an error message in case of any failure
  void _showError(String message) {
    ToastHelper.showToast(message, contentType: ContentType.failure);
  }

  void _startLiveChat() async {
    if (liveChatUrl != null) {
      final uri = Uri.parse(liveChatUrl!);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        _showError('couldNotOpenLiveChat'.tr());
      }
    } else {
      _showError('liveChatIsNotAvailable'.tr());
    }
  }
}
