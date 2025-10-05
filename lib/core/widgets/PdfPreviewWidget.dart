
import 'package:flutter/material.dart';
import 'package:pdfx/pdfx.dart';

class PdfPreviewWidget extends StatefulWidget {
  final String pdfFilePath;
  final double width;
  final double height;

  const PdfPreviewWidget(
      {super.key, required this.pdfFilePath, required this.width, required this.height, Function()? onErrorCallback});

  @override
  _PdfPreviewWidgetState createState() => _PdfPreviewWidgetState();
}

class _PdfPreviewWidgetState extends State<PdfPreviewWidget> {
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
