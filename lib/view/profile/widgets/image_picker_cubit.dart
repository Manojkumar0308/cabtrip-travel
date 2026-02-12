import 'dart:io';
import 'package:bloc/bloc.dart';
import 'package:customer/core/styles/colorsRes.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:path_provider/path_provider.dart';

class ImagePickerCubit extends Cubit<String?> {
  final ImagePicker _picker = ImagePicker();
  String? selectedPath;
  bool _isPicking = false;

  ImagePickerCubit() : super(null);

  Future<void> pickImage(ImageSource source) async {
    if (_isPicking) return;
    _isPicking = true;
    try {
      final XFile? pickedFile = await _picker.pickImage(source: source);
      if (pickedFile == null) {
        _isPicking = false;
        return;
      }

      // 🔒 Copy file to prevent camera temp cleanup
      final tempDir = await getTemporaryDirectory();
      final safeCopy = await File(pickedFile.path)
          .copy('${tempDir.path}/${DateTime.now().millisecondsSinceEpoch}.jpg');

      final File? croppedFile = await _cropImage(safeCopy);
      if (croppedFile == null || !await croppedFile.exists()) {
        _isPicking = false;
        return;
      }

      final XFile? compressedFile = await _compressImage(croppedFile);
      if (compressedFile == null) {
        debugPrint('Compression failed');
        _isPicking = false;
        return;
      }

      selectedImagePath(compressedFile.path);
    } catch (e, st) {
      debugPrint('Image pick error: $e\n$st');
    } finally {
      _isPicking = false;
    }
  }

  Future<File?> _cropImage(File imageFile) async {
    try {
      final CroppedFile? cropped = await ImageCropper().cropImage(
        sourcePath: imageFile.path,
        aspectRatio: const CropAspectRatio(ratioX: 1.0, ratioY: 1.0),
        compressFormat: ImageCompressFormat.jpg,
        compressQuality: 100,
        uiSettings: [
          AndroidUiSettings(
            toolbarTitle: 'Crop Image',
            toolbarColor: ColorsRes.appColor,
            toolbarWidgetColor: Colors.white,
            lockAspectRatio: false,
            statusBarColor: ColorsRes.appColor,
            backgroundColor: Colors.black,

            hideBottomControls: false,
          ),
          IOSUiSettings(title: 'Crop Image'),
        ],
      );

      return cropped != null ? File(cropped.path) : null;
    } catch (e) {
      debugPrint('Crop error: $e');
      return null;
    }
  }

  Future<XFile?> _compressImage(File file) async {
    try {
      final dir = await getTemporaryDirectory();
      final targetPath =
          '${dir.path}/${DateTime.now().millisecondsSinceEpoch}.jpg';
      return await FlutterImageCompress.compressAndGetFile(
        file.path,
        targetPath,
        quality: 85,
      );
    } catch (e) {
      debugPrint('Compression error: $e');
      return null;
    }
  }

  void selectedImagePath(String path) {
    selectedPath = path;
    emit(selectedPath);
  }

  void emptyImagePath(String path) {
    selectedPath = path;
    emit(selectedPath);
  }
  void clearImage() {
    selectedPath = null;
    emit(null); // clear image from UI
  }
}
