import 'dart:convert';
import 'package:http/http.dart' as http;

void main() async {
  final urlString = 'https://fal.run/fal-ai/nano-banana-pro/edit';
  
  final falKey = 'fal_sk_2fc8295beaea4995acb635c56557c3d0:739f16697e53c0eef363034885c6b41c';
  final referenceUrl = 'https://upload.wikimedia.org/wikipedia/commons/4/48/Outdoors-man-portrait_%28cropped%29.jpg';
  
  try {
    final response = await http.post(
      Uri.parse(urlString),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Key $falKey',
      },
      body: jsonEncode({
        'prompt': 'Change the background to a professional corporate office. INSTRUCTION: PIXEL PRIORITY MODE. Maintain the exact same facial features as the reference images — same eyes, nose shape, jawline contour, and skin texture. IDENTITY LOCK: ABSOLUTE.',
        'image_url': referenceUrl,
      }),
    );

    print('----------');
    print('Endpoint: $urlString');
    print('Status: ${response.statusCode}');
    print('Body: ${response.body}');
  } catch (e) {
    print('Error on $urlString: $e');
  }
}
