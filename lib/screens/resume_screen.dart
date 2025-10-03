import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';


class ResumeScreen extends StatefulWidget {
  const ResumeScreen({super.key}); 
  @override
  _ResumeScreenState createState() => _ResumeScreenState();
}

class _ResumeScreenState extends State<ResumeScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _mailController = TextEditingController();
  final _contactController = TextEditingController();
  final _addressController = TextEditingController();
  final _aboutController = TextEditingController();
  final _educationController = TextEditingController();
  final _experienceController = TextEditingController();
  final _skillsController = TextEditingController();
  final _languagesController = TextEditingController();
  final _hobbiesController = TextEditingController();
  final _projectsController = TextEditingController();
  final _certificationsController = TextEditingController();
  final _achievementsController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _mailController.dispose();
    _contactController.dispose();
    _addressController.dispose();
    _aboutController.dispose();
    _educationController.dispose();
    _experienceController.dispose();
    _skillsController.dispose();
    _languagesController.dispose();
    _hobbiesController.dispose();
    _projectsController.dispose();
    _certificationsController.dispose();
    _achievementsController.dispose();
    super.dispose();
  }

  Future<void> _downloadResume() async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        build: (pw.Context context) {
          return pw.Container(
            padding: const pw.EdgeInsets.all(20),
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: PdfColor.fromInt(0xFF000000)),
            ),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                if (_nameController.text.isNotEmpty)
                  pw.Text(_nameController.text,
                      style: pw.TextStyle(
                          fontSize: 24, fontWeight: pw.FontWeight.bold, font: pw.Font.helveticaBold())),
                          
                if (_aboutController.text.isNotEmpty)
                  pw.Padding(
                    padding: const pw.EdgeInsets.only(top: 8),
                    child: pw.Text(_aboutController.text),
                  ),
                pw.SizedBox(height: 10),
                if (_mailController.text.isNotEmpty ||
                    _contactController.text.isNotEmpty ||
                    _addressController.text.isNotEmpty)
                  pw.Text(
                    [
                      _mailController.text,
                      _contactController.text,
                      _addressController.text
                    ].where((e) => e.isNotEmpty).join(' | '),
                    style: pw.TextStyle(fontSize: 12, font: pw.Font.helvetica()),
                  ),
                pw.Divider(),
                _buildSection('Education', _educationController.text),
                _buildSection('Experience', _experienceController.text),
                _buildSection('Skills', _skillsController.text),
                _buildSection('Languages', _languagesController.text),
                _buildSection('Hobbies', _hobbiesController.text),
                _buildSection('Projects', _projectsController.text),
                _buildSection('Certifications', _certificationsController.text),
                _buildSection('Achievements', _achievementsController.text),
              ],
            ),
          );
        },
      ),
    );

    await Printing.layoutPdf(
        onLayout: (PdfPageFormat format) async => pdf.save());
  }

  pw.Widget _buildSection(String title, String content) {
  if (content.isEmpty) return pw.SizedBox();

  // Split content into lines (each becomes a bullet point)
  final lines = content.split('\n').where((line) => line.trim().isNotEmpty);

  return pw.Padding(
    padding: const pw.EdgeInsets.only(top: 12),
    child: pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(title,
            style: pw.TextStyle(
              fontSize: 16,
              fontWeight: pw.FontWeight.bold,
              color: PdfColors.indigo,
              font: pw.Font.helveticaBold(),  // use Helvetica Bold
            )),
        pw.SizedBox(height: 4),
        ...lines.map(
          (line) => pw.Bullet(
            text: line.trim(),
            style: pw.TextStyle(fontSize: 12, font: pw.Font.helvetica()),
          ),
        ),
      ],
    ),
  );
}


  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final boxColor = isDark ? Colors.grey[800] : Colors.grey[200];

    return Scaffold(
      appBar: AppBar(title: Text('Resume Builder')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Input fields
              _buildTextField('Name', _nameController),
              _buildTextField('Email', _mailController),
              _buildTextField('Contact', _contactController),
              _buildTextField('Address', _addressController),
              _buildTextField('About Me', _aboutController, maxLines: 2),
              _buildTextField('Education', _educationController, maxLines: 2),
              _buildTextField('Experience', _experienceController, maxLines: 2),
              _buildTextField('Skills', _skillsController, maxLines: 2),
              _buildTextField('Languages', _languagesController),
              _buildTextField('Hobbies', _hobbiesController),
              _buildTextField('Projects', _projectsController, maxLines: 2),
              _buildTextField('Certifications', _certificationsController),
              _buildTextField('Achievements', _achievementsController),

              SizedBox(height: 20),
              // Preview Box
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: boxColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (_nameController.text.isNotEmpty)
                      Text(_nameController.text,
                          style: TextStyle(
                              fontSize: 22, fontWeight: FontWeight.bold)),
                    if (_aboutController.text.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(_aboutController.text),
                      ),
                    SizedBox(height: 10),
                    if (_mailController.text.isNotEmpty ||
                        _contactController.text.isNotEmpty ||
                        _addressController.text.isNotEmpty)
                      Text(
                        [
                          _mailController.text,
                          _contactController.text,
                          _addressController.text
                        ].where((e) => e.isNotEmpty).join(' | '),
                        style: TextStyle(fontSize: 12),
                      ),
                    Divider(),
                    _buildPreviewSection('Education', _educationController.text),
                    _buildPreviewSection('Experience', _experienceController.text),
                    _buildPreviewSection('Skills', _skillsController.text),
                    _buildPreviewSection('Languages', _languagesController.text),
                    _buildPreviewSection('Hobbies', _hobbiesController.text),
                    _buildPreviewSection('Projects', _projectsController.text),
                    _buildPreviewSection('Certifications', _certificationsController.text),
                    _buildPreviewSection('Achievements', _achievementsController.text),
                  ],
                ),
              ),
              SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: _downloadResume,
                icon: Icon(Icons.download),
                label: Text('Download as PDF'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller,
      {int maxLines = 1}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(),
        ),
        maxLines: maxLines,
      ),
    );
  }

  Widget _buildPreviewSection(String title, String content) {
    if (content.isEmpty) return SizedBox();
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style:
                  TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.blue)),
          Text(content, style: TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}
