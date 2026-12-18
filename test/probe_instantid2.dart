import 'dart:convert';
import 'package:http/http.dart' as http;

void main() async {
  final url = Uri.parse('https://fal.run/fal-ai/instantid/standard');
  final falKey = 'fal_sk_2fc8295beaea4995acb635c56557c3d0:739f16697e53c0eef363034885c6b41c';
  
  // A direct URL to a face
  final referenceUrl = 'https://upload.wikimedia.org/wikipedia/commons/4/48/Outdoors-man-portrait_%28cropped%29.jpg';
  
  try {
    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Key $falKey',
      },
      body: jsonEncode({
        'prompt': 'A professional corporate headshot',
        'face_image_url': referenceUrl,
        'image_size': 'portrait_4_3',
      }),
    );

    print('Status Code: ${response.statusCode}');
    print('Body: ${response.body}');
  } catch (e) {
    print('Error: $e');
  }
}
