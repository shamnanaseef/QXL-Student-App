import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qxlstudent/constants/textstyle.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class MaterialItem {
  final String title;
  final String url;
  final DateTime? dueOn;
  final bool isLocked;

  MaterialItem({
    required this.title,
    required this.isLocked,
    required this.url,
    required this.dueOn,
  });
}

class MaterialPages extends ConsumerStatefulWidget {
  //final Siblings sibling;
  const MaterialPages({super.key, });

  @override
  ConsumerState<MaterialPages> createState() => _MaterialPagesState();
}

class _MaterialPagesState extends ConsumerState<MaterialPages> {
  @override
  Widget build(BuildContext context) {
    String? selectedValue;

    final List<MaterialItem> pdfList = [
      MaterialItem(
        title: 'Chapter 1 - Introduction',
        dueOn: DateTime.now().add(const Duration(days: 3)),
        url:
            'https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf',
        isLocked: false,
      ),
      MaterialItem(
        title: 'Chapter 2 - Advanced Topics',
        dueOn: DateTime.now().add(const Duration(days: 1)),
        url:
            'https://file-examples.com/storage/fe3f9b83e7140c77df9d1cc/2017/10/file-sample_150kB.pdf',
        isLocked: true,
      ),
      MaterialItem(
        title: 'Chapter 3 - Practice Material',
        dueOn: DateTime.now().add(const Duration(days: 1)),
        url:
            'https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf',
        isLocked: false,
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: Text("Materials"), centerTitle: true),
      body:Center(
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
                "No Materials Yet!",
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
                "Your materials will appear here\nonce your tutor uploads them.",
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

          
        
      // body: Column(
      //   children: [
      //     const SizedBox(height: 20),
      //     Padding(
      //       padding: const EdgeInsets.all(15.0),
      //       child: Container(
      //         margin: const EdgeInsets.symmetric(horizontal: 5),
      //         padding: const EdgeInsets.symmetric(horizontal: 5),
      //         decoration: BoxDecoration(
      //           border: Border.all(color: appColor, width: 1.5),
      //           borderRadius: BorderRadius.circular(12),
      //         ),
      //         child: DropdownButtonHideUnderline(
      //           child: DropdownButton<String>(
      //             items: [],
      //             value: selectedValue,
      //             hint: Text("Select Course", style: Textstyle.headline),
      //             icon: Icon(Icons.arrow_drop_down, color: appColor),
      //             isExpanded: true,
      //             onChanged: (value) {},
      //           ),
      //         ),
      //       ),
      //     ),

      //     pdfList.isEmpty
              // ? Center(
              //   child: Padding(
              //     padding: const EdgeInsets.all(20.0),
              //     child: Text(
              //       "No Materials Available",
              //       style: Textstyle.headline,
              //     ),
              //   ),
              // )
              // : Expanded(
              //   child: ListView.builder(
              //     itemCount: pdfList.length,
              //     itemBuilder: (context, index) {
              //       final pdf = pdfList[index];
              //       return ListTile(
              //         leading: const Icon(
              //           Icons.picture_as_pdf,
              //           color: Colors.red,
              //           size: 32,
              //         ),
              //         title: Text(pdf.title, style: Textstyle.headline),
              //         trailing: Icon(
              //           pdf.isLocked ? Icons.lock : Icons.lock_open,
              //           color: pdf.isLocked ? Colors.grey : Colors.green,
              //         ),
              //         onTap: () {
              //           if (!pdf.isLocked) {
              //             Navigator.push(
              //               context,
      //                       MaterialPageRoute(
      //                         builder: (context) => PdfViewerPage(pdf: pdf),
      //                       ),
      //                     );
      //                   } else {
      //                     ScaffoldMessenger.of(context).showSnackBar(
      //                       const SnackBar(content: Text('This PDF is locked')),
      //                     );
      //                   }
      //                 },
      //               );
      //             },
      //           ),
      //         ),
      //   ],
      // ),
    );
  }
}

class PdfViewerPage extends StatefulWidget {
  final MaterialItem pdf;

  const PdfViewerPage({super.key, required this.pdf});

  @override
  State<PdfViewerPage> createState() => _PdfViewerPageState();
}

class _PdfViewerPageState extends State<PdfViewerPage> {
  bool _isLoading = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.pdf.title)),
      body: Stack(
        children: [
          SfPdfViewer.network(
            widget.pdf.url,
            onDocumentLoaded: (details) {
              setState(() {
                _isLoading = false;
              });
            },
            onDocumentLoadFailed: (details) {
              setState(() {
                _isLoading = false;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Failed to load PDF')),
              );
            },
          ),
          if (_isLoading) const Center(child: CircularProgressIndicator()),
        ],
      ),
    );
  }
}
