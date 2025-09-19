import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ComplaintDetailsPage extends StatefulWidget {
  const ComplaintDetailsPage({super.key});

  @override
  State<ComplaintDetailsPage> createState() => _ComplaintDetailsPageState();
}

class _ComplaintDetailsPageState extends State<ComplaintDetailsPage> {
  File? _pickedImage;
  final picker = ImagePicker();

  String selectedServiceType = "Warranty";
  String selectedEngineer = "Rahul Kumar - 2010301";

  final List<String> serviceTypes = ["Warranty", "Out of Warranty", "AMC"];
  final List<String> engineers = [
    "Rahul Kumar - 2010301",
    "Ankit Sharma - 2010302",
    "Ravi Verma - 2010303",
  ];

  Future<void> _pickImage(ImageSource source) async {
    final pickedFile = await picker.pickImage(source: source, imageQuality: 70);
    if (pickedFile != null) {
      setState(() {
        _pickedImage = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
        width: size.width,
        height: size.height,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFC8DEF2), Color(0xFFFFFFFF)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Noida Service Center",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "Start your amazing learning journey",
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                    Container(
                      width: 40,
                      height: 42,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.black),
                      ),
                      child: IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.notifications_outlined,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildStatCard("Total Complaints", "146", Colors.blue),
                    _buildStatCard("Resolved Complaints", "56", Colors.green),
                    _buildStatCard("Open Complaints", "56", Colors.red),
                  ],
                ),
                const SizedBox(height: 20),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.white.withOpacity(0.9),
                    border: Border.all(color: Colors.black),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            GestureDetector(
                              onTap: () => _showImagePickerBottomSheet(),
                              child: CircleAvatar(
                                radius: 35,
                                backgroundColor: Colors.grey[200],
                                child:
                                    _pickedImage != null
                                        ? ClipOval(
                                          child: Image.file(
                                            _pickedImage!,
                                            width: 90,
                                            height: 90,
                                            fit: BoxFit.cover,
                                          ),
                                        )
                                        : Stack(
                                          children: [
                                            Center(
                                              child: ClipOval(
                                                child: Image.network(
                                                  "https://icons.veryicon.com/png/o/miscellaneous/simple-linear-icon-library/personnel-4.png",
                                                  width: 45,
                                                  height: 45,
                                                  fit: BoxFit.cover,
                                                ),
                                              ),
                                            ),
                                            const Align(
                                              alignment: Alignment.bottomRight,
                                              child: Icon(
                                                Icons.add_a_photo,
                                                size: 20,
                                                color: Colors.black,
                                              ),
                                            ),
                                          ],
                                        ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "Complaint Number",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  _buildEditableField("Entre Your Complaint Number"),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Text(
                              "View",
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),
                        _buildLabel("Name"),
                        _buildEditableField("Entre Your Name"),

                        _buildLabel("Address"),
                        _buildEditableField(
                          "Entre Your Address",
                          maxLines: 3,
                        ),

                        _buildLabel("Mobile Number"),
                        _buildEditableField("Entre Your Mobile Number"),

                        _buildLabel("Issue"),
                        _buildEditableField("Entre Your Issue"),

                        _buildLabel("Product Model"),
                        _buildEditableField("Entre Your Product Model"),

                        _buildLabel("Serial"),
                        _buildEditableField("Entre Your Serial"),

                        _buildLabel("Date of Purchase"),
                        _buildEditableField("Entre Your Mobile Number"),

                        _buildLabel("Warranty Date"),
                        _buildEditableField("Entre Your Warranty Date"),

                        _buildLabel("Close Date"),
                        _buildEditableField("Entre Your Close Date"),

                        _buildLabel("Service Type"),
                        _buildDropdown(
                          value: selectedServiceType,
                          items: serviceTypes,
                          onChanged:
                              (val) =>
                                  setState(() => selectedServiceType = val!),
                        ),

                        _buildLabel("Choose Engineer"),
                        _buildDropdown(
                          value: selectedEngineer,
                          items: engineers,
                          onChanged:
                              (val) => setState(() => selectedEngineer = val!),
                        ),

                        _buildLabel("Engineer Remarks"),
                        _buildEditableField("Entre Your Engineer Remarks"),

                        const SizedBox(height: 20),

                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xFF3F4CAD),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 14),
                            ),
                            onPressed: () {},
                            child: const Text(
                              "Assign to Engineer",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showImagePickerBottomSheet() {
    showModalBottomSheet(
      context: context,
      builder:
          (ctx) => SafeArea(
            child: Wrap(
              children: [
                ListTile(
                  leading: const Icon(Icons.photo_library),
                  title: const Text("Pick from Gallery"),
                  onTap: () {
                    Navigator.pop(ctx);
                    _pickImage(ImageSource.gallery);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.camera_alt),
                  title: const Text("Take a Photo"),
                  onTap: () {
                    Navigator.pop(ctx);
                    _pickImage(ImageSource.camera);
                  },
                ),
              ],
            ),
          ),
    );
  }

  static Widget _buildStatCard(String title, String count, Color color) {
    return Container(
      width: 110,
      height: 94,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white, fontSize: 12),
          ),
          const SizedBox(height: 8),
          Text(
            count,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  static Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 4),
      child: Text(
        text,
        style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
      ),
    );
  }

  static Widget _buildEditableField(String hintText, {int maxLines = 1}) {
    return Container(
      decoration: BoxDecoration(
        // gradient: const LinearGradient(
        //   colors: [
        //     Color(0xFFC8DEF2),
        //     Color(0xFFFFFFFF)
        //   ],
        //   begin: Alignment.topLeft,
        //   end: Alignment.bottomRight,
        // ),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.black12),
      ),
      child: TextFormField(
        maxLines: maxLines,
        decoration:  InputDecoration(hintText: hintText,
          contentPadding: EdgeInsets.all(12),
          border: InputBorder.none,
        ),
      ),
    );
  }

  /// Dropdown
  static Widget _buildDropdown({
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      decoration: BoxDecoration(
        // gradient: const LinearGradient(
        //   colors: [
        //     Color(0xFFC8DEF2),
        //     Color(0xFFFFFFFF)
        //   ],
        //   begin: Alignment.topLeft,
        //   end: Alignment.bottomRight,
        // ),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.black12),
      ),
      child: DropdownButtonFormField<String>(
        value: value,
        decoration: const InputDecoration(
          border: InputBorder.none,
          contentPadding: EdgeInsets.all(12),
        ),
        items:
            items
                .map((e) => DropdownMenuItem<String>(value: e, child: Text(e)))
                .toList(),
        onChanged: onChanged,
      ),
    );
  }
}
