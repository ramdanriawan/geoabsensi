
import 'package:flutter/material.dart';
import 'package:pdfx/pdfx.dart';

class CustomPdfPreviewWidget extends StatefulWidget {
  final String pdfFilePath;
  final double width;
  final double height;

  const CustomPdfPreviewWidget(
      {super.key, required this.pdfFilePath, required this.width, required this.height, Function()? onErrorCallback});

  @override
  _CustomPdfPreviewWidgetState createState() => _CustomPdfPreviewWidgetState();
}

class _CustomPdfPreviewWidgetState extends State<CustomPdfPreviewWidget> {
  late PdfController _pdfController;

  @override
  void initState() {
    super.initState();
    _pdfController = PdfController(
      document: PdfDocument.openFile(widget.pdfFilePath),
    );
  }

  @override
  void dispose() {
    _pdfController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width, height: widget.height,
      child: PdfView(
        controller: _pdfController,
        renderer: (PdfPage? page) async {
          final pdfPageImage =
              await page!.render(width: widget.width, height: widget.height);

          return pdfPageImage;
        },
      ),
    );
  }
}
