import 'package:flutter/material.dart';
import 'package:geoabsensi/core/helpers/util.dart';
import 'dart:io';

class CustomCameraImagePickerContainer extends StatefulWidget {
  Function(File file) callback;

  CustomCameraImagePickerContainer({super.key, required this.callback});

  @override
  CustomCameraImagePickerContainerState createState() =>
      CustomCameraImagePickerContainerState();
}

class CustomCameraImagePickerContainerState
    extends State<CustomCameraImagePickerContainer> {
  File? _imageFile;

  Future<void> _pickImageFromCamera() async {
    final pickedFile = await util.pickImageFromCamera();

    if (pickedFile != null) {
      _imageFile = File(pickedFile.path);
      widget.callback(File(pickedFile.path));

      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: _pickImageFromCamera,
          child: Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.black12),
            ),
            child: _imageFile == null
                ? Icon(Icons.camera_alt, size: 50, color: Colors.grey[700])
                : ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.file(_imageFile!, fit: BoxFit.cover),
                  ),
          ),
        ),
      ],
    );
  }
}
