import 'dart:convert';
import 'package:http/http.dart' as http;

void main() async {
  final urlString = 'https://fal.run/fal-ai/nano-banana-pro/edit/openapi.json';
  final falKey = 'fal_sk_2fc8295beaea4995acb635c56557c3d0:739f16697e53c0eef363034885c6b41c';
  
  try {
    final response = await http.get(
      Uri.parse(urlString),
      headers: {
        'Authorization': 'Key $falKey',
      }
    );
    print('Schema: ${response.body}');
    
    // Test the payload directly as well using reference_images
    final referenceUrl = 'https://upload.wikimedia.org/wikipedia/commons/4/48/Outdoors-man-portrait_%28cropped%29.jpg';
    final payloadResponse = await http.post(
      Uri.parse('https://fal.run/fal-ai/nano-banana-pro/edit'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Key $falKey',
      },
      body: jsonEncode({
        'prompt': 'Change the background to a professional corporate office.',
        'reference_images': [
          {
            'image_url': referenceUrl
          }
        ]
      }),
    );
    
    print('Payload Test 1: ${payloadResponse.statusCode} - ${payloadResponse.body}');
  } catch (e) {
    print('Error: $e');
  }
}
