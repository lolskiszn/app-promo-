import 'dart:convert';
import 'package:http/http.dart' as http;

void main() async {
  final urlString = 'https://fal.run/fal-ai/nano-banana-2';
  final falKey = 'fal_sk_2fc8295beaea4995acb635c56557c3d0:739f16697e53c0eef363034885c6b41c';
  
  try {
    final response = await http.post(
      Uri.parse(urlString),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Key $falKey',
      },
      body: jsonEncode({
        'prompt': 'A futuristic cyberpunk city with flying cars.',
        'aspect_ratio': '16:9'
      }),
    );
    
    print('Status Code: ${response.statusCode}');
    if (response.statusCode != 200) {
      print('Body: ${response.body}');
    } else {
      print('Success!');
      print('Body: ${response.body.substring(0, 100)}...'); // Print start
    }
  } catch (e) {
    print('Error: $e');
  }
}
