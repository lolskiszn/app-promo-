import json
import urllib.request

url = 'https://fal.run/fal-ai/nano-banana-pro/edit'
data = {
    'prompt': 'Change the background to a professional corporate office.',
    'image_url': 'https://upload.wikimedia.org/wikipedia/commons/4/48/Outdoors-man-portrait_%28cropped%29.jpg'
}

req = urllib.request.Request(url, data=json.dumps(data).encode('utf-8'), method='POST')
req.add_header('Content-Type', 'application/json')
req.add_header('Authorization', 'Key fal_sk_2fc8295beaea4995acb635c56557c3d0:739f16697e53c0eef363034885c6b41c')

try:
    response = urllib.request.urlopen(req)
    print(response.read())
except urllib.error.HTTPError as e:
    print(e.code)
    print(json.dumps(json.loads(e.read().decode('utf-8')), indent=2))
