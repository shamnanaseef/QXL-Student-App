import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:file_picker/file_picker.dart';
import 'package:qxlstudent/constants/textstyle.dart';




class PdfItem {
  final String title;
  final String url;
  final DateTime? dueOn;

  PdfItem({required this.title, required this.url, required this.dueOn});
}

class AssignmentPage extends StatefulWidget {
  const AssignmentPage({super.key});

  @override
  State<AssignmentPage> createState() => _AssignmentPageState();
}

class _AssignmentPageState extends State<AssignmentPage> {
  final List<PdfItem> pdfList = [
    PdfItem(
      title: 'Chapter 1 - Introduction',
      dueOn: DateTime.now().add(const Duration(days: 3)),
      url: 'https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf',
    ),
    PdfItem(
      title: 'Chapter 2 - Advanced Topics',
      dueOn: DateTime.now().add(const Duration(days: 1)),
      url: 'https://file-examples.com/storage/fe3f9b83e7140c77df9d1cc/2017/10/file-sample_150kB.pdf',
    ),
    PdfItem(
      title: 'Chapter 3 - Practice Material',
      dueOn: DateTime.now().add(const Duration(days: 1)),
      url: 'https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf',
    ),
  ];

  final Map<int, bool> _isUploading = {};

  Future<void> _pickAndUploadFile(int index) async {
    try {
      setState(() => _isUploading[index] = true);

      FilePickerResult? result = await FilePicker.platform.pickFiles();

      if (result != null && result.files.single.path != null) {
        final filePath = result.files.single.path!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Selected file: ${result.files.single.name}')),
        );

        // TODO: Upload logic here if using Firebase
        await Future.delayed(const Duration(seconds: 2)); // simulate upload delay

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('File uploaded successfully!')),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No file selected')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Upload failed: $e')),
      );
    } finally {
      setState(() => _isUploading[index] = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Assignments"),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              /// Illustration
              Image.asset(
                'assets/images/No notifcations.png',
                height: 180,
              ),

              const SizedBox(height: 10),

              /// Title
              const Text(
                "No Assignments Yet!",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 12),

              /// Subtitle
              Text(
                "Your assignments will appear here\nonce your tutor uploads them.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.black.withOpacity(0.7),
                  fontSize: 12,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ),

          
        
         //Column(children: [
          // const SizedBox(height: 20),
          // Text("Assignments", style: Theme.of(context).textTheme.bodyMedium),
          // const SizedBox(height: 8),


          // ✅ List of Assignments
          // Expanded(
          //   child: ListView.builder(
          //     itemCount: pdfList.length,
          //     itemBuilder: (context, index) {
          //       final pdf = pdfList[index];
          //       final isUploading = _isUploading[index] ?? false;

          //       return Card(
          //         margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          //         elevation: 3,
          //         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          //         child: ListTile(
          //           leading: const Icon(Icons.picture_as_pdf, color: Colors.red, size: 32),
          //           title: Text(pdf.title, style: Textstyle.headline),
          //           subtitle: Text(
          //             pdf.dueOn!.difference(DateTime.now()).inDays == 0
          //                 ? 'Due Today'
          //                 : 'Due in ${pdf.dueOn!.difference(DateTime.now()).inDays} days',
          //             style: Textstyle.discription,
          //           ),
          //           trailing: isUploading
          //               ? const SizedBox(
          //                   height: 24,
          //                   width: 24,
          //                   child: CircularProgressIndicator(strokeWidth: 2),
          //                 )
          //               : IconButton(
          //                   icon: const Icon(Icons.upload_file, color: Colors.blueAccent),
          //                   onPressed: () => _pickAndUploadFile(index),
          //                 ),
          //           onTap: () {
          //             Navigator.push(
          //               context,
          //               MaterialPageRoute(builder: (context) => PdfViewerPage(pdf: pdf)),
          //             );
          //           },
          //         ),
          //       );
          //     },
          //   ),
          // ),
   // ],)
        
    );
  }
}

class PdfViewerPage extends StatefulWidget {
  final PdfItem pdf;

  const PdfViewerPage({super.key, required this.pdf});

  @override
  State<PdfViewerPage> createState() => _PdfViewerPageState();
}

class _PdfViewerPageState extends State<PdfViewerPage> {
  bool _isLoading = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.pdf.title),
        backgroundColor: appColor,
      ),
      body: Stack(
        children: [
          SfPdfViewer.network(
            widget.pdf.url,
            onDocumentLoaded: (_) => setState(() => _isLoading = false),
            onDocumentLoadFailed: (_) => setState(() => _isLoading = false),
          ),
          if (_isLoading)
            const Center(child: CircularProgressIndicator()),
        ],
      ),
    );
  }
}
