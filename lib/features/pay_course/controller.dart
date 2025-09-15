import 'dart:io';

import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';

class PayCoursePageController extends GetxController {
//   // تعريف مفتاح AES وطول الـ IV الصحيح
//   final key = encrypt.Key.fromUtf8(
//     'my32lengthsupersecretnooneknows1',
//   ); // 32 حرف
//   final iv = encrypt.IV.fromLength(16); // 16 بايت

//   VideoPlayerController? videoController;
//   RxBool isLoading = false.obs;
//   RxBool isPlaying = false.obs;
//  Future<void> encryptAssetAndSave(String assetPath, String fileName) async {
//   final dir = await getApplicationDocumentsDirectory();

//   // قراءة البايتات من الـ asset
//   final data = await rootBundle.load(assetPath);
//   final bytes = data.buffer.asUint8List();

//   // تشفير AES
//   final encrypter = encrypt.Encrypter(encrypt.AES(key));
//   final encrypted = encrypter.encryptBytes(bytes, iv: iv);

//   // حفظ كملف .enc
//   final encryptedFile = File("${dir.path}/$fileName.enc");
//   await encryptedFile.writeAsBytes(encrypted.bytes);
// }

//   // فك التشفير وتشغيل الفيديو
//   Future<void> decryptAndPlay(String fileName) async {
//     isLoading.value = true;

//     final dir = await getApplicationDocumentsDirectory();
//     final encryptedFile = File("${dir.path}/$fileName.enc");
//     if (!encryptedFile.existsSync()) throw Exception("الفيديو غير موجود");

//     final encryptedBytes = await encryptedFile.readAsBytes();

//     // تشفير AES
//     final encrypter = encrypt.Encrypter(encrypt.AES(key));
//     final decrypted = encrypter.decryptBytes(
//       encrypt.Encrypted(encryptedBytes),
//       iv: iv,
//     );

//     final tempFile = File("${dir.path}/temp_$fileName.mp4");
//     await tempFile.writeAsBytes(decrypted);

//     videoController = VideoPlayerController.file(tempFile);
//     await videoController!.initialize();
//     videoController!.play();
//     isPlaying.value = true;

//     videoController!.addListener(() {
//       isPlaying.value = videoController!.value.isPlaying;
//     });

//     isLoading.value = false;
//   }

//   void togglePlay() {
//     if (videoController == null) return;
//     if (videoController!.value.isPlaying) {
//       videoController!.pause();
//     } else {
//       videoController!.play();
//     }
//     isPlaying.value = videoController!.value.isPlaying;
//   }

//   @override
//   void onClose() {
//     videoController?.dispose();
//     super.onClose();
//   }
}
