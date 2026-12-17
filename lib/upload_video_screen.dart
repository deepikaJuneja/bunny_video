import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'bunny_Video.dart';
import 'bunny_api_service.dart';

class UploadTestScreen extends StatefulWidget {
  const UploadTestScreen({Key? key}) : super(key: key);

  @override
  State<UploadTestScreen> createState() => _UploadTestScreenState();
}

class _UploadTestScreenState extends State<UploadTestScreen> {
  final BunnyApiService _apiService = BunnyApiService();

  bool _isUploading = false;

  Future<void> _pickAndUploadMultipleFiles() async {
    List<PlatformFile> files = await FilePicker.pickFiles();

    if (files.isNotEmpty) {
      setState(() {
        _isUploading = true;
      });

      int totalFiles = files.length;
      int successCount = 0;

      for (final file in files) {
        String fileName = file.name;
        String cloudPath = '$fileName'; // change storage zone name

        try {
          List<int> fileBytes = await file.readAsBytes();

          bool success = await _apiService.uploadVideoFileWeb(
            bytes: fileBytes,
            fileName: cloudPath,
          );

          if (success) {
            successCount++;
          }
        } catch (e) {
          print('❌ फाइल $fileName रीड करने में एरर: $e');
        }
      }

      setState(() {
        _isUploading = false;
      });

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '✅ $totalFiles में से $successCount फाइल्स सफलतापूर्वक अपलोड हो गईं!',
          ),
          backgroundColor: successCount == totalFiles
              ? Colors.green
              : Colors.orange,
        ),
      );
    } else {
      print('यूज़र ने कोई फाइल नहीं चुनी');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Admin File Upload'), centerTitle: true),
      body: Column(
        children: [
          Center(
            child: _isUploading
                // जब फाइल अपलोड हो रही हो, तो यह दिखेगा
                ? const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircularProgressIndicator(),
                      SizedBox(height: 16),
                      Text(
                        'Cloud पर जा रहा है... कृपया प्रतीक्षा करें',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  )
                // डिफ़ॉल्ट अवस्था में यह बटन दिखेगा
                : ElevatedButton.icon(
                    onPressed: _pickAndUploadMultipleFiles,
                    icon: const Icon(Icons.cloud_upload),
                    label: const Text('फाइल चुनें और Upload करें'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 14,
                      ),
                      textStyle: const TextStyle(fontSize: 16),
                    ),
                  ),
          ),
          SizedBox(height: 50),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => BunnyVideo()),
              );
            },
            child: Text("Play Video"),
          ),
        ],
      ),
    );
  }
}
