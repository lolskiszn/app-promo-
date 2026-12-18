import 'dart:convert';
import 'package:http/http.dart' as http;

void main() async {
  final endpoints = [
    'https://fal.run/fal-ai/flux-pro/max',
    'https://fal.run/fal-ai/flux/max',
    'https://fal.run/fal-ai/flux.2-max',
    'https://fal.run/fal-ai/flux-2.0/max',
    'https://fal.run/black-forest-labs/flux.2-max',
    'https://fal.run/black-forest-labs/flux-2-max',
    'https://fal.run/fal-ai/flux-pro/v2',
    'https://fal.run/fal-ai/flux-v2',
    'https://fal.run/fal-ai/flux.2',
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

      print('Testing: $urlString');
      print('Status Code: ${response.statusCode}');
      if (response.statusCode != 404) {
        print('Body: ${response.body}');
      }
      print('---');
    } catch (e) {
      print('Error on $urlString: $e');
    }
  }
}
