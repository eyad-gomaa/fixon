import 'package:dartz/dartz.dart';
import 'package:fixon/core/networking/api_service.dart';

class ChatbotRepo {
  final ApiService apiService;
  ChatbotRepo({required this.apiService});

  Future<Either<String, String>> sendMessage(String message) async {
    try {
      final response = await apiService.request(
        endPoint: '/car-advisor',
        method: RequestMethod.post,
        data: {'message': message},
        transform: (json) => json['body']['reply'] as String,
      );
      return Right(response);
    } catch (e) {
      return Left(e.toString());
    }
  }
}
