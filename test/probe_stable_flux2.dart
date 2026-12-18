import 'dart:convert';
import 'package:http/http.dart' as http;

void main() async {
  final endpoints = [
    'https://fal.run/fal-ai/flux/dev/image-to-image',
    'https://fal.run/fal-ai/flux-pro/v1.1-ultra/image-to-image',
    'https://fal.run/fal-ai/flux-pro/image-to-image',
  ];
  
  final falKey = 'fal_sk_2fc8295beaea4995acb635c56557c3d0:739f16697e53c0eef363034885c6b41c';
  final referenceUrl = 'https://upload.wikimedia.org/wikipedia/commons/4/48/Outdoors-man-portrait_%28cropped%29.jpg';
  
  for (final urlString in endpoints) {
    try {
      final response = await http.post(
        Uri.parse(urlString),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Key $falKey',
        },
        body: jsonEncode({
          'prompt': 'Transform into professional studio headshot',
          'image_url': referenceUrl,
        }),
      );

      print('----------');
      print('Endpoint: $urlString');
      print('Status: ${response.statusCode}');
    } catch (e) {
      print('Error on $urlString: $e');
    }
  }
}
