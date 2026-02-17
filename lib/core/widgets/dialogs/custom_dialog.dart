import 'package:fixon/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fixon/core/manager/assets_manager/image_manager.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';

class CustomDialog {
  /// Shows a success dialog that appears for 2 seconds with fade animation
  static void showSuccessDialog({
    required BuildContext context,
    String? title,
    String? message,
    Duration duration = const Duration(seconds: 2),
  }) {
    // Create overlay entry
    final overlay = Overlay.of(context);
    late OverlayEntry overlayEntry;

    overlayEntry = OverlayEntry(
      builder: (context) => _SuccessDialogOverlay(
        title: title ?? 'Success!',
        message: message ?? 'Operation completed successfully',
        onDismiss: () {
          overlayEntry.remove();
        },
      ),
    );

    // Insert overlay
    overlay.insert(overlayEntry);

    // Auto dismiss after duration
    Future.delayed(duration, () {
      if (overlayEntry.mounted) {
        overlayEntry.remove();
      }
    });
  }

  static void showErrorDialog({
    required BuildContext context,
    String? title,
    String? message,
    Duration duration = const Duration(seconds: 2),
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,

      builder: (context) => _ErrorDialogOverlay(
        title: title ?? 'Error!',
        message: message ?? 'Operation completed with error',
        onDismiss: () {
          Navigator.of(context).pop();
        },
      ),
    );

    // Auto dismiss after duration
    Future.delayed(duration, () {
      if (Navigator.of(context).canPop()) {
        Navigator.of(context).pop();
      }
    });
  }

  /// Shows a custom dialog with custom content
  static void showCustomDialog({
    required BuildContext context,
    required Widget child,
    bool barrierDismissible = true,
    Color? barrierColor,
  }) {
    showDialog(
      context: context,
      barrierDismissible: barrierDismissible,
      barrierColor: barrierColor ?? Colors.black54,
      builder: (context) => child,
    );
  }
}

class _SuccessDialogOverlay extends StatefulWidget {
  final String title;
  final String message;
  final VoidCallback onDismiss;

  const _SuccessDialogOverlay({
    required this.title,
    required this.message,
    required this.onDismiss,
  });

  @override
  State<_SuccessDialogOverlay> createState() => _SuccessDialogOverlayState();
}

class _SuccessDialogOverlayState extends State<_SuccessDialogOverlay>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );

    // Start fade in animation
    _fadeController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Container(
        width: double.infinity,
        height: double.infinity,
        color: Colors.black.withOpacity(0.3),
        child: Center(
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 50),
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(Assets.images.dialogBg.path),
                  fit: BoxFit.cover,
                ),
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    widget.title,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    widget.message,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w400,
                      color: Colors.black87,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Transform.translate(
                    offset: Offset(0, 50),
                    child: CustomImage(
                      image: Assets.images.succesImage.path,
                      height: 100,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Alternative implementation using flutter_animate for more control
class AnimatedSuccessDialog extends StatefulWidget {
  final String title;
  final String message;
  final Duration duration;
  final VoidCallback? onComplete;

  const AnimatedSuccessDialog({
    super.key,
    required this.title,
    required this.message,
    this.duration = const Duration(seconds: 10),
    this.onComplete,
  });

  @override
  State<AnimatedSuccessDialog> createState() => _AnimatedSuccessDialogState();
}

class _AnimatedSuccessDialogState extends State<AnimatedSuccessDialog> {
  @override
  void initState() {
    super.initState();
    // Auto dismiss after duration
    Future.delayed(widget.duration, () {
      if (mounted) {
        widget.onComplete?.call();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Container(
        width: double.infinity,
        height: double.infinity,
        color: Colors.black.withOpacity(0.3),
        child: Center(
          child:
              Container(
                    margin: const EdgeInsets.symmetric(horizontal: 40),
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Success Icon with animation
                        CustomImage(image: "", height: 80)
                            .animate()
                            .scale(
                              begin: const Offset(0.5, 0.5),
                              end: const Offset(1.0, 1.0),
                              duration: 300.ms,
                              curve: Curves.elasticOut,
                            )
                            .fadeIn(duration: 200.ms),

                        const SizedBox(height: 16),

                        // Title with animation
                        Text(
                              widget.title,
                              style: Theme.of(context).textTheme.headlineSmall
                                  ?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87,
                                  ),
                              textAlign: TextAlign.center,
                            )
                            .animate()
                            .fadeIn(delay: 200.ms, duration: 300.ms)
                            .slideY(
                              begin: 0.3,
                              end: 0.0,
                              curve: Curves.easeOut,
                            ),
                      ],
                    ),
                  )
                  .animate()
                  .fadeIn(duration: 200.ms)
                  .scale(
                    begin: const Offset(0.8, 0.8),
                    end: const Offset(1.0, 1.0),
                    curve: Curves.easeOutBack,
                  )
                  .then(
                    delay: widget.duration - const Duration(milliseconds: 300),
                  )
                  .fadeOut(duration: 300.ms)
                  .scale(
                    begin: const Offset(1.0, 1.0),
                    end: const Offset(0.8, 0.8),
                    curve: Curves.easeInBack,
                  ),
        ),
      ),
    );
  }
}

/// Extension to easily show success dialog from any context

class _ErrorDialogOverlay extends StatefulWidget {
  final String title;
  final String message;
  final VoidCallback onDismiss;

  const _ErrorDialogOverlay({
    required this.title,
    required this.message,
    required this.onDismiss,
  });

  @override
  State<_ErrorDialogOverlay> createState() => _ErrorDialogOverlayState();
}

class _ErrorDialogOverlayState extends State<_ErrorDialogOverlay>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );

    // Start fade in animation
    _fadeController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 40),
          padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 50),
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(Assets.images.dialogBg.path),
              fit: BoxFit.cover,
            ),
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Title
              Text(
                widget.title,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              // Message
              Text(
                widget.message,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w400,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),

              Transform.translate(
                offset: Offset(0, 50),
                child: CustomImage(
                  image: Assets.images.errorImage.path,
                  height: 110,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

extension SuccessDialogExtension on BuildContext {
  void showSuccessDialog({
    String? title,
    String? message,
    Duration duration = const Duration(seconds: 2),
  }) {
    CustomDialog.showSuccessDialog(
      context: this,
      title: title,
      message: message,
      duration: duration,
    );
  }

  void showErrorDialog({
    String? title,
    String? message,
    Duration duration = const Duration(seconds: 2),
  }) {
    CustomDialog.showErrorDialog(
      context: this,
      title: title,
      message: message,
      duration: duration,
    );
  }
}
