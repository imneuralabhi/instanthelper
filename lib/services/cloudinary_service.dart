import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'dart:io';

class CloudinaryService {
  final Dio _dio = Dio();

  Future<String?> uploadImage(File imageFile) async {
    try {
      final cloudName = dotenv.env['CLOUDINARY_CLOUD_NAME'] ?? '';
      final apiKey = dotenv.env['CLOUDINARY_API_KEY'] ?? '';
      final apiSecret = dotenv.env['CLOUDINARY_API_SECRET'] ?? '';

      if (cloudName.isEmpty) return null;

      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final signature = _generateSignature(timestamp, apiSecret);

      final formData = FormData.fromMap({
        'file': await MultipartFile.fromFile(imageFile.path),
        'api_key': apiKey,
        'timestamp': timestamp.toString(),
        'signature': signature,
      });

      final response = await _dio.post(
        'https://api.cloudinary.com/v1_1/$cloudName/image/upload',
        data: formData,
      );

      if (response.statusCode == 200) {
        return response.data['secure_url'] as String;
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  String _generateSignature(int timestamp, String apiSecret) {
    final data = 'timestamp=$timestamp$apiSecret';
    final bytes = utf8.encode(data);
    return base64.encode(bytes).substring(0, 32);
  }
}
