import 'dart:math' as math;

import 'package:flutter/material.dart';

void main() {
  runApp(const ProfilePageApp());
}

const Color _primaryRed = Color(0xFFDC3A4C);
const Color _fieldBorderColor = Color(0xFFD9D9D9);

class ProfilePageApp extends StatelessWidget {
  const ProfilePageApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Profile Page',
      theme: ThemeData(
        fontFamily: 'Inter',
        scaffoldBackgroundColor: const Color(0xFFF7F7F7),
        appBarTheme: const AppBarTheme(
          backgroundColor: _primaryRed,
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            fontFamily: 'Inter',
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool _isAccountEditing = false;

  void _setAccountEditing(bool value) {
    setState(() {
      _isAccountEditing = value;
    });
  }

  void _onDocumentSave() {
    setState(() {
      _isAccountEditing = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: const Color(0xFFF7F7F7),
        appBar: AppBar(
          title: const Text(
            'My Profile',
            style: TextStyle(fontFamily: 'Inter'),
          ),
          elevation: 0,
          backgroundColor: _primaryRed,
          centerTitle: true,
        ),
        body: Column(
          children: [
            Container(
              color: Colors.white,
              child: const TabBar(
                indicatorColor: _primaryRed,
                indicatorWeight: 3,
                labelColor: _primaryRed,
                unselectedLabelColor: Color.fromARGB(255, 102, 101, 101),
                labelStyle: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
                tabs: [
                  Tab(height: 50, text: 'Account'),
                  Tab(text: 'Document'),
                ],
              ),
            ),
            const Divider(height: 1, color: Colors.grey),
            Expanded(
              child: TabBarView(
                children: [
                  _AccountTab(
                    isEditing: _isAccountEditing,
                    onEditChanged: _setAccountEditing,
                  ),
                  _DocumentTab(onSaveChanges: _onDocumentSave),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AccountTab extends StatefulWidget {
  final bool isEditing;
  final ValueChanged<bool> onEditChanged;

  const _AccountTab({required this.isEditing, required this.onEditChanged});

  @override
  State<_AccountTab> createState() => _AccountTabState();
}

class _AccountTabState extends State<_AccountTab> {
  final TextEditingController _fullNameController = TextEditingController(
    text: 'Redtruq',
  );
  final TextEditingController _mobileController = TextEditingController(
    text: '1234567891',
  );
  final TextEditingController _emailController = TextEditingController(
    text: 'Infy@gmail.com',
  );
  final TextEditingController _genderController = TextEditingController(
    text: 'Male',
  );
  final TextEditingController _streetController = TextEditingController(
    text: 'Sathy Rd',
  );
  final TextEditingController _areaController = TextEditingController(
    text: 'Cbe',
  );
  final TextEditingController _cityController = TextEditingController(
    text: 'Cbe',
  );
  final TextEditingController _stateController = TextEditingController(
    text: 'Tn',
  );
  final TextEditingController _pincodeController = TextEditingController(
    text: 'Tn',
  );

  final TextEditingController _bankNameController = TextEditingController(
    text: 'SBI',
  );
  final TextEditingController _accountHolderController = TextEditingController(
    text: 'Redtruq',
  );
  final TextEditingController _accountNumberController = TextEditingController(
    text: '2324454545454343',
  );
  final TextEditingController _ifscController = TextEditingController(
    text: '2324454545454343',
  );
  final TextEditingController _accountTypeController = TextEditingController(
    text: 'Savings',
  );

  final TextEditingController _vehicleNumberController = TextEditingController(
    text: 'TN99AB1234',
  );
  final TextEditingController _vehicleTypeController = TextEditingController(
    text: '',
  );

  final List<String> _genderOptions = ['Female', 'Male', 'Other'];
  final List<String> _accountTypeOptions = ['Savings', 'Current', 'Salary'];
  final List<String> _vehicleTypeOptions = [
    'Sedan',
    'Hatchback',
    'SUV',
    'Bike',
  ];

  @override
  void dispose() {
    _fullNameController.dispose();
    _mobileController.dispose();
    _emailController.dispose();
    _genderController.dispose();
    _streetController.dispose();
    _areaController.dispose();
    _cityController.dispose();
    _stateController.dispose();
    _pincodeController.dispose();
    _bankNameController.dispose();
    _accountHolderController.dispose();
    _accountNumberController.dispose();
    _ifscController.dispose();
    _accountTypeController.dispose();
    _vehicleNumberController.dispose();
    _vehicleTypeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _SectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const _SectionHeading(title: 'Basic Details'),
                const SizedBox(height: 16),
                const _ProfilePhotoSection(),
                const SizedBox(height: 24),
                _InfoField(
                  controller: _fullNameController,
                  label: 'Full Name*',
                  enabled: widget.isEditing,
                ),
                _InfoField(
                  controller: _mobileController,
                  label: 'Mobile Number*',
                  enabled: widget.isEditing,
                ),
                _InfoField(
                  controller: _emailController,
                  label: 'Email*',
                  enabled: widget.isEditing,
                ),
                _InfoDropdownField(
                  controller: _genderController,
                  label: 'Gender*',
                  enabled: widget.isEditing,
                  options: _genderOptions,
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        _genderController.text = value;
                      });
                    }
                  },
                ),
                _InfoField(
                  controller: _streetController,
                  label: 'Street / Road Name*',
                  enabled: widget.isEditing,
                ),
                _InfoField(
                  controller: _areaController,
                  label: 'Area / Locality',
                  enabled: widget.isEditing,
                ),
                _InfoField(
                  controller: _cityController,
                  label: 'City / Town *',
                  enabled: widget.isEditing,
                ),
                _InfoField(
                  controller: _stateController,
                  label: 'State *',
                  enabled: widget.isEditing,
                ),
                _InfoField(
                  controller: _pincodeController,
                  label: 'Pincode *',
                  enabled: widget.isEditing,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _SectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const _SectionHeading(title: 'Bank Details'),
                const SizedBox(height: 16),
                _InfoField(
                  controller: _bankNameController,
                  label: 'Bank Name *',
                  enabled: widget.isEditing,
                ),
                _InfoField(
                  controller: _accountHolderController,
                  label: 'Account Holder Name *',
                  enabled: widget.isEditing,
                ),
                _InfoField(
                  controller: _accountNumberController,
                  label: 'Account Number *',
                  enabled: widget.isEditing,
                ),
                _InfoField(
                  controller: _ifscController,
                  label: 'IFSC Code *',
                  enabled: widget.isEditing,
                ),
                _InfoDropdownField(
                  controller: _accountTypeController,
                  label: 'Account Type *',
                  enabled: widget.isEditing,
                  options: _accountTypeOptions,
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        _accountTypeController.text = value;
                      });
                    }
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _SectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const _SectionHeading(title: 'Vehicle Details'),
                const SizedBox(height: 16),
                _InfoField(
                  controller: _vehicleNumberController,
                  label: 'Vehicle Details',
                  enabled: widget.isEditing,
                ),
                _InfoDropdownField(
                  controller: _vehicleTypeController,
                  label: 'Vehicle Type',
                  enabled: widget.isEditing,
                  options: _vehicleTypeOptions,
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        _vehicleTypeController.text = value;
                      });
                    }
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          widget.isEditing
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 110,
                      height: 40,
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          backgroundColor: Colors.white,
                          side: const BorderSide(color: Color(0xFFD9D9D9)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          padding: EdgeInsets.zero,
                        ),
                        onPressed: () {
                          widget.onEditChanged(false);
                        },
                        child: const Text(
                          'Cancel',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    SizedBox(
                      width: 110,
                      height: 40,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _primaryRed,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          padding: EdgeInsets.zero,
                        ),
                        onPressed: () {
                          final tabController = DefaultTabController.of(
                            context,
                          );
                          tabController.animateTo(1);
                        },
                        child: const Text(
                          'Next',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                )
              : Center(
                  child: SizedBox(
                    width: 110,
                    height: 40,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _primaryRed,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: EdgeInsets.zero,
                      ),
                      onPressed: () {
                        widget.onEditChanged(true);
                      },
                      child: const Text(
                        'Edit',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _DocumentTab extends StatefulWidget {
  final VoidCallback onSaveChanges;

  const _DocumentTab({required this.onSaveChanges});

  @override
  State<_DocumentTab> createState() => _DocumentTabState();
}

class _DocumentTabState extends State<_DocumentTab> {
  bool _isEditing = false;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _SectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const _SectionHeading(title: 'KYC Documents'),
                const SizedBox(height: 20),
                const _DocumentUploadField(
                  label: 'Aadhaar Card *',
                  fileName: 'Aadhaar.png',
                ),
                const SizedBox(height: 16),
                const _DocumentUploadField(
                  label: 'PAN Card *',
                  fileName: 'PAN.png',
                ),
                const SizedBox(height: 16),
                const _DocumentUploadField(
                  label: 'Driving License *',
                  fileName: 'License.png',
                ),
                const SizedBox(height: 16),
                const _DocumentUploadField(
                  label: 'RC Book *',
                  fileName: 'RC.png',
                ),
                const SizedBox(height: 16),
                const _DocumentUploadField(
                  label: 'Bank Passbook *',
                  fileName: 'book.png',
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          _isEditing
              ? Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 48,
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            backgroundColor: Colors.white,
                            side: const BorderSide(color: Colors.black54),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () {
                            setState(() {
                              _isEditing = false;
                            });
                          },
                          child: const Text(
                            'Cancel',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: SizedBox(
                        height: 48,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _primaryRed,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () {
                            setState(() {
                              _isEditing = false;
                            });
                            widget.onSaveChanges();
                          },
                          child: const Text(
                            'Save Changes',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                )
              : Center(
                  child: SizedBox(
                    width: 180,
                    height: 48,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _primaryRed,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        setState(() {
                          _isEditing = true;
                        });
                      },
                      child: const Text(
                        'Edit',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
        ],
      ),
    );
  }
}

class _DocumentUploadField extends StatelessWidget {
  final String label;
  final String fileName;

  const _DocumentUploadField({required this.label, required this.fileName});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildFieldLabel(label),
        const SizedBox(height: 10),
        CustomPaint(
          painter: _DashedBorderPainter(
            color: const Color.fromRGBO(220, 58, 76, 0.35),
          ),
          child: Container(
            height: 90,
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Center(
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFF6DEE1),
                  borderRadius: BorderRadius.circular(28),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 10,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.visibility_outlined,
                      color: _primaryRed,
                      size: 18,
                    ),
                    const SizedBox(width: 10),
                    Text(
                      fileName,
                      style: const TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: _primaryRed,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

Widget _buildFieldLabel(String label) {
  return Text(
    label,
    style: const TextStyle(
      fontFamily: 'Inter',
      fontSize: 13,
      fontWeight: FontWeight.w400,
      color: Color(0xFF9E9E9E),
    ),
  );
}

class _DashedBorderPainter extends CustomPainter {
  final Color color;

  const _DashedBorderPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;

    final rrect = RRect.fromRectAndRadius(
      Offset.zero & size,
      const Radius.circular(16),
    );

    final path = Path()..addRRect(rrect);
    final metrics = path.computeMetrics();

    for (final metric in metrics) {
      double distance = 0;
      const double dashLength = 8;
      const double dashGap = 6;

      while (distance < metric.length) {
        final double nextDistance = math.min(
          distance + dashLength,
          metric.length,
        );
        final Path extractPath = metric.extractPath(distance, nextDistance);
        canvas.drawPath(extractPath, paint);
        distance = nextDistance + dashGap;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _SectionCard extends StatelessWidget {
  final Widget child;

  const _SectionCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(0, 0, 0, 0.05),
            blurRadius: 14,
            offset: Offset(0, 6),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: child,
    );
  }
}

class _SectionHeading extends StatelessWidget {
  final String title;

  const _SectionHeading({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        fontFamily: 'Inter',
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: Colors.black,
      ),
    );
  }
}

class _ProfilePhotoSection extends StatelessWidget {
  const _ProfilePhotoSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 88,
          width: 88,
          decoration: BoxDecoration(
            color: _primaryRed,
            shape: BoxShape.circle,
            boxShadow: const [
              BoxShadow(
                color: Color.fromRGBO(220, 58, 76, 0.25),
                blurRadius: 10,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: const Icon(Icons.camera_alt, size: 32, color: Colors.white),
        ),
        const SizedBox(height: 12),
        const Text(
          'Profile Photo',
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Color(0xFF9E9E9E),
          ),
        ),
      ],
    );
  }
}

class _InfoField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final bool enabled;

  const _InfoField({
    required this.label,
    required this.controller,
    required this.enabled,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildFieldLabel(label),
          const SizedBox(height: 6),
          SizedBox(
            height: 48,
            child: TextFormField(
              controller: controller,
              enabled: enabled,
              style: const TextStyle(
                color: Color(0xFF757575),
                fontFamily: 'Inter',
                fontSize: 15,
              ),
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: _fieldBorderColor),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: _fieldBorderColor),
                ),
                disabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: _fieldBorderColor),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: _primaryRed),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoDropdownField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final bool enabled;
  final List<String> options;
  final ValueChanged<String?> onChanged;

  const _InfoDropdownField({
    required this.label,
    required this.controller,
    required this.enabled,
    required this.options,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final selectedValue = options.contains(controller.text) ? controller.text : null;
    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildFieldLabel(label),
          const SizedBox(height: 6),
          Container(
            height: 48,
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: _fieldBorderColor),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Stack(
              children: [
                Positioned.fill(
                  child: DropdownButtonHideUnderline(
                    child: ButtonTheme(
                      alignedDropdown: true,
                      child: DropdownButton<String>(
                        value: selectedValue,
                        isExpanded: true,
                        icon: const SizedBox.shrink(),
                        onChanged: enabled ? onChanged : null,
                        style: const TextStyle(
                          color: Color(0xFF757575),
                          fontFamily: 'Inter',
                          fontSize: 15,
                        ),
                        dropdownColor: Colors.white,
                        items: options.map((option) {
                          return DropdownMenuItem<String>(
                            value: option,
                            child: Text(
                              option,
                              style: const TextStyle(
                                color: Color(0xFF555555),
                                fontFamily: 'Inter',
                                fontSize: 15,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  right: 0,
                  top: 0,
                  bottom: 0,
                  child: IgnorePointer(
                    child: Container(
                      width: 48,
                      decoration: const BoxDecoration(
                        color: _primaryRed,
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(7),
                          bottomRight: Radius.circular(7),
                        ),
                      ),
                      child: const Icon(
                        Icons.keyboard_arrow_down,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
