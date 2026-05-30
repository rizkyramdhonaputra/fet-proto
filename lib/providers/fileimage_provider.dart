import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

class FileImageNotifier extends AsyncNotifier<File> {
  @override
  Future<File> build() {
    return Future.value(File(''));
  }

  Future<void> pickImage(ImageSource source) async {
    final imagePicker = ImagePicker();
    final pickedFile = await imagePicker.pickImage(source: source);
    if (pickedFile != null) {
      state = AsyncData(File(pickedFile.path));
    }
  }

  Future<void> removeFile() async {
    state = AsyncData(File(''));
  }
}

final fileImageProvider = AsyncNotifierProvider<FileImageNotifier, File>(
  FileImageNotifier.new,
);
