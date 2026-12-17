import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:video_with_bunny/bunny_api_service.dart';

import 'bunny_Video.dart';

class Videoscreen extends StatelessWidget {
  const Videoscreen({super.key});
  static final _api = BunnyApiService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("show video")),
      body: Column(
        children: [
          Center(
            // child: ElevatedButton(
            //   onPressed: () async {
            //     List<PlatformFile> files = await FilePicker.pickFiles();
            //     // int totalFiles = files.length;
            //     // int successCount = 0;
            //     if (files.isNotEmpty) {
            //       for (final file in files) {
            //         print(file.name);
            //         print(file.readAsBytes());
            //         String fileName = file.name;
            //         try {
            //           List<int> fileBytes = await file.readAsBytes();
            //           // bool suceess = await _api.uploadFile(fileBytes, fileName);
            //           if (suceess) {}
            //         } catch (e) {
            //           print(e.toString());
            //         }
            //       }
            //     } else {
            //       print('User canceled the picker');
            //       // User canceled the picker
            //     }
            //
            //     showDialog(
            //       context: context,
            //       builder: (context) {
            //         return AlertDialog(
            //           title: Text("video uploaded successfully"),
            //           actions: [
            //             TextButton(
            //               onPressed: () {
            //                 Navigator.pop(context);
            //               },
            //               child: Text("Ok"),
            //             ),
            //           ],
            //         );
            //       },
            //     );
            //   },
            //
            //   //print('Picked ${videos.length} video .Ts files.');
            //   child: Text("attach file"),
            // ),
          ),
          SizedBox(height: 30,),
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
