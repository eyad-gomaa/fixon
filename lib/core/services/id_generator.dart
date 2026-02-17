import 'dart:math';

class IdGenerator {
 int generateUniqueIntId() {
    final random = Random();
    return DateTime.now().millisecondsSinceEpoch + random.nextInt(100000);
  }
}