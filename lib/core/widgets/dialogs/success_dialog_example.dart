import 'package:fixon/core/widgets/dialogs/custom_dialog.dart';
import 'package:flutter/material.dart';

/// Example usage of the success dialog
class SuccessDialogExample extends StatelessWidget {
  const SuccessDialogExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Success Dialog Example')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                // Method 1: Using the static method
                CustomDialog.showSuccessDialog(
                  context: context,
                  title: 'Success!',
                  message: 'Your action was completed successfully.',
                );
              },
              child: const Text('Show Success Dialog (Method 1)'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Method 2: Using the extension
                context.showSuccessDialog(
                  title: 'Great!',
                  message: 'Operation completed with fade animation.',
                  duration: const Duration(seconds: 3),
                );
              },
              child: const Text('Show Success Dialog (Method 2)'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Method 3: Using the animated widget directly
                showDialog(
                  context: context,
                  barrierDismissible: false,
                  builder: (context) => AnimatedSuccessDialog(
                    title: 'Custom Success',
                    message: 'This dialog has custom animations and duration.',
                    duration: const Duration(seconds: 4),
                    onComplete: () {
                      Navigator.of(context).pop();
                    },
                  ),
                );
              },
              child: const Text('Show Animated Success Dialog'),
            ),
          ],
        ),
      ),
    );
  }
}
