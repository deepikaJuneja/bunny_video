import 'package:http/http.dart' as http;

class BunnyApiService {
  final String _region = 'sg';
  final String _storageZone = 'storaged-video';
  final String _folderName = "_folderName";
  final String _accessKey = '721b296a-04fd-4a4a-960e2e9aecf7-d645-457e';

  Future<bool> uploadVideoFileWeb({
    required List<int> bytes,
    required String fileName,
  }) async {
    try {
      final Uri url = Uri.parse(
        'https://$_region.storage.bunnycdn.com/$_storageZone/$_folderName/$fileName',
      );

      var request = http.Request('PUT', url);

      request.headers['AccessKey'] = _accessKey;
      request.headers['Content-Type'] = 'application/octet-stream';
      request.bodyBytes = bytes;

      final http.StreamedResponse response = await request.send();

      if (response.statusCode == 201) {
        print('✅ Web से अपलोड सफल: $fileName');
        return true;
      } else {
        print('❌ अपलोड फेल. Status: ${response.statusCode}');
        return false;
      }
    } catch (e) {
      print('❌ एरर: $e');
      return false;
    }
  }
}