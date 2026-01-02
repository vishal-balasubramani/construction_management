import 'package:flutter/material.dart';
import '../models/mock_data.dart';

class DPRSubmissionScreen extends StatefulWidget {
  final String submittedBy;
  final String submitTo;
  
  const DPRSubmissionScreen({
    Key? key,
    this.submittedBy = 'Manager',
    this.submitTo = 'Engineer',
  }) : super(key: key);

  @override
  State<DPRSubmissionScreen> createState() => _DPRSubmissionScreenState();
}

class _DPRSubmissionScreenState extends State<DPRSubmissionScreen> {
  String? selectedProject;
  final List<Map<String, dynamic>> uploadedImages = [];
  final TextEditingController workDescriptionController = TextEditingController();
  final TextEditingController remarksController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Submit DPR to ${widget.submitTo}'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Info banner
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(Icons.info, color: Theme.of(context).colorScheme.primary),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Submitting as ${widget.submittedBy} to ${widget.submitTo} for review',
                      style: const TextStyle(fontSize: 13),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            _buildSectionTitle('Project Selection'),
            const SizedBox(height: 12),
            _buildProjectDropdown(),
            const SizedBox(height: 24),
            _buildSectionTitle('Photo Upload'),
            const SizedBox(height: 12),
            _buildPhotoUploadSection(),
            const SizedBox(height: 24),
            _buildSectionTitle('Work Details'),
            const SizedBox(height: 12),
            _buildWorkDetailsForm(),
            const SizedBox(height: 24),
            _buildSectionTitle('Workers Present'),
            const SizedBox(height: 12),
            _buildWorkersList(),
            const SizedBox(height: 24),
            _buildSectionTitle('Materials Used'),
            const SizedBox(height: 12),
            _buildMaterialsList(),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _submitDPR,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Colors.white,
                ),
                child: Text(
                  'Submit DPR to ${widget.submitTo}',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildProjectDropdown() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        child: DropdownButton<String>(
          isExpanded: true,
          underline: const SizedBox(),
          hint: const Text('Select Project'),
          value: selectedProject,
          items: MockData.projects
              .map<DropdownMenuItem<String>>((project) => DropdownMenuItem<String>(
                    value: project['name'] as String,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          project['name'] as String,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          project['location'] as String,
                          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                        ),
                      ],
                    ),
                  ))
              .toList(),
          onChanged: (value) {
            setState(() {
              selectedProject = value;
            });
          },
        ),
      ),
    );
  }

  Widget _buildPhotoUploadSection() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _buildUploadButton(
                'Camera',
                Icons.camera_alt,
                () => _addPhoto('Camera'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildUploadButton(
                'Gallery',
                Icons.photo_library,
                () => _addPhoto('Gallery'),
              ),
            ),
          ],
        ),
        if (uploadedImages.isNotEmpty) ...[
          const SizedBox(height: 16),
          SizedBox(
            height: 120,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: uploadedImages.length,
              itemBuilder: (context, index) {
                final image = uploadedImages[index];
                return _buildImageCard(image, index);
              },
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildUploadButton(String label, IconData icon, VoidCallback onTap) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Icon(
                icon,
                size: 40,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 8),
              Text(
                label,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImageCard(Map<String, dynamic> image, int index) {
    return Card(
      margin: const EdgeInsets.only(right: 12),
      child: Container(
        width: 120,
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Center(
                  child: Icon(Icons.image, size: 40),
                ),
              ),
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(
                      image['verified'] ? Icons.check_circle : Icons.pending,
                      size: 14,
                      color: image['verified'] ? Colors.green : Colors.orange,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      image['verified'] ? 'Valid' : 'Checking',
                      style: const TextStyle(fontSize: 10),
                    ),
                  ],
                ),
                InkWell(
                  onTap: () => _removePhoto(index),
                  child: const Icon(Icons.close, size: 16, color: Colors.red),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWorkDetailsForm() {
    return Column(
      children: [
        TextField(
          controller: workDescriptionController,
          maxLines: 3,
          decoration: InputDecoration(
            hintText: 'Describe work completed today...',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: remarksController,
          maxLines: 2,
          decoration: InputDecoration(
            hintText: 'Additional remarks (optional)',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
      ],
    );
  }

  Widget _buildWorkersList() {
    return Card(
      child: Column(
        children: MockData.workers.map((worker) {
          return CheckboxListTile(
            value: worker['present'],
            onChanged: (value) {
              setState(() {
                worker['present'] = value!;
              });
            },
            title: Text(worker['name']),
            subtitle: Text('${worker['role']} • ₹${worker['rate']}/day'),
            secondary: CircleAvatar(
              child: Text(worker['name'][0]),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildMaterialsList() {
    return Card(
      child: Column(
        children: MockData.materials.map((material) {
          return ListTile(
            leading: Icon(
              Icons.inventory_2,
              color: Theme.of(context).colorScheme.primary,
            ),
            title: Text(material['name']),
            subtitle: Text('Available: ${material['available']} ${material['unit']}'),
            trailing: SizedBox(
              width: 100,
              child: TextField(
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: 'Used',
                  suffix: Text(material['unit']),
                  border: const OutlineInputBorder(),
                  isDense: true,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  void _addPhoto(String source) {
    setState(() {
      uploadedImages.add({
        'source': source,
        'verified': uploadedImages.length % 2 == 0,
        'timestamp': DateTime.now(),
      });
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Photo added from $source'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _removePhoto(int index) {
    setState(() {
      uploadedImages.removeAt(index);
    });
  }

  void _submitDPR() {
    if (selectedProject == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a project')),
      );
      return;
    }

    if (uploadedImages.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please upload at least one photo')),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(Icons.check_circle, color: Colors.green),
            const SizedBox(width: 12),
            const Text('DPR Submitted'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Your DPR has been submitted to ${widget.submitTo} for review!'),
            const SizedBox(height: 16),
            _buildDialogInfo('Submitted By', widget.submittedBy),
            _buildDialogInfo('Submitted To', widget.submitTo),
            _buildDialogInfo('Project', selectedProject!),
            _buildDialogInfo('Photos', '${uploadedImages.length}'),
            _buildDialogInfo('Workers', '${MockData.workers.where((w) => w['present']).length}'),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Row(
                children: [
                  Icon(Icons.verified_user, color: Colors.green),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Status: Pending Review\\nIntegrity Score: 95%',
                      style: TextStyle(fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }

  Widget _buildDialogInfo(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    workDescriptionController.dispose();
    remarksController.dispose();
    super.dispose();
  }
}