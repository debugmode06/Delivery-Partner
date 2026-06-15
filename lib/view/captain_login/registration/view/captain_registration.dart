import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:file_picker/file_picker.dart';

class CaptainRegistrationScreen extends StatefulWidget {
  const CaptainRegistrationScreen({super.key});

  @override
  State<CaptainRegistrationScreen> createState() => _CaptainRegistrationScreenState();
}

class _CaptainRegistrationScreenState extends State<CaptainRegistrationScreen> {
  int _currentStep = 0; // 0: Profile, 1: Address, 2: Bank, 3: Documents

  // Form keys
  final _profileFormKey = GlobalKey<FormState>();
  final _addressFormKey = GlobalKey<FormState>();
  final _bankFormKey = GlobalKey<FormState>();

  // Step 1: Profile controllers
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _genderController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _vehicleNoController = TextEditingController();
  final TextEditingController _vehicleTypeController = TextEditingController();

  // Step 2: Address controllers
  final TextEditingController _streetController = TextEditingController();
  final TextEditingController _areaController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _stateController = TextEditingController();
  final TextEditingController _pincodeController = TextEditingController();
  final TextEditingController _countryController = TextEditingController();

  // Step 3: Bank controllers
  final TextEditingController _bankNameController = TextEditingController();
  final TextEditingController _accNoController = TextEditingController();
  final TextEditingController _confirmAccNoController = TextEditingController();
  final TextEditingController _ifscController = TextEditingController();

  // Step 4: Documents upload mock state
  String? _panFile;
  String? _aadhaarFile;
  String? _bankPassbookFile;
  String? _drivingLicenseFile;
  String? _rcBookFile;

  @override
  void dispose() {
    _nameController.dispose();
    _genderController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _vehicleNoController.dispose();
    _vehicleTypeController.dispose();

    _streetController.dispose();
    _areaController.dispose();
    _cityController.dispose();
    _stateController.dispose();
    _pincodeController.dispose();
    _countryController.dispose();

    _bankNameController.dispose();
    _accNoController.dispose();
    _confirmAccNoController.dispose();
    _ifscController.dispose();
    super.dispose();
  }

  void _nextStep() {
    if (_currentStep == 0) {
      if (_profileFormKey.currentState!.validate()) {
        setState(() => _currentStep = 1);
      }
    } else if (_currentStep == 1) {
      if (_addressFormKey.currentState!.validate()) {
        setState(() => _currentStep = 2);
      }
    } else if (_currentStep == 2) {
      if (_bankFormKey.currentState!.validate()) {
        setState(() => _currentStep = 3);
      }
    }
  }

  void _prevStep() {
    if (_currentStep > 0) {
      setState(() => _currentStep--);
    } else {
      Navigator.pop(context);
    }
  }

  Future<void> _pickDocument(String docName, Function(String) onUploaded) async {
    try {
      FilePickerResult? result = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['jpg', 'pdf', 'png', 'jpeg'],
      );

      if (result != null && result.files.single.name.isNotEmpty) {
        String fileName = result.files.single.name;
        setState(() {
          onUploaded(fileName);
        });
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("$docName uploaded: $fileName"),
            backgroundColor: const Color(0xff4CAF50),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error picking file: $e"),
          backgroundColor: Colors.redAccent,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          if (_currentStep == 5)
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Image.asset(
                "assets/images/bottom_part.png",
                fit: BoxFit.cover,
              ),
            ),
          SafeArea(
            child: Column(
              children: [
                // Top Navigation Bar
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: _prevStep,
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.grey[300]!),
                          ),
                          child: const Icon(Icons.arrow_back, color: Colors.black, size: 20),
                        ),
                      ),
                    ],
                  ),
                ),

                // Main Content Area
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (_currentStep < 3) ...[
                          // Heading Titles
                          _buildHeaderSection(),
                          const SizedBox(height: 20),

                          // Step Indicator Progress Bar
                          _buildStepIndicator(),
                          const SizedBox(height: 16),

                          // Folder Vector Illustration
                          _buildFolderIllustration(),
                          const SizedBox(height: 16),

                          // Card Containing Input Form
                          _buildStepCard(),
                          const SizedBox(height: 20),

                          // Next Action Button (separated)
                          _buildNextButton(),
                        ] else if (_currentStep == 3) ...[
                          // Document Upload Stage
                          _buildDocumentUploadLayout(),
                        ] else if (_currentStep == 4) ...[
                          // Under Verification Stage
                          _buildUnderVerificationLayout(),
                        ] else if (_currentStep == 5) ...[
                          // Registration Complete Stage
                          _buildRegistrationCompleteLayout(),
                        ],
                        const SizedBox(height: 30),
                      ],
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

  // 1. Header titles depending on active step
  Widget _buildHeaderSection() {
    String title = "";
    String subtitle = "";
    if (_currentStep == 0) {
      title = "Personal Information";
      subtitle = "Enter your details so we can get to know you better";
    } else if (_currentStep == 1) {
      title = "Personal information";
      subtitle = "Enter the details so we can get to know and serve better";
    } else if (_currentStep == 2) {
      title = "Address Details";
      subtitle = "Enter your bank information so transactions can be processed";
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.radioCanada(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          subtitle,
          style: GoogleFonts.inter(
            fontSize: 13,
            color: Colors.grey[600],
            height: 1.3,
          ),
        ),
      ],
    );
  }

  // 2. Custom step indicator layout
  Widget _buildStepIndicator() {
    return Row(
      children: [
        _buildStepNode("Profile", _currentStep >= 0, _currentStep == 0),
        _buildDottedLine(_currentStep >= 1),
        _buildStepNode("Address", _currentStep >= 1, _currentStep == 1),
        _buildDottedLine(_currentStep >= 2),
        _buildStepNode("Bank Details", _currentStep >= 2, _currentStep == 2),
      ],
    );
  }

  Widget _buildStepNode(String label, bool isCompleted, bool isActive) {
    return Row(
      children: [
        Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isCompleted ? const Color(0xff4CAF50) : Colors.transparent,
            border: Border.all(
              color: isCompleted ? const Color(0xff4CAF50) : Colors.grey[350]!,
              width: 1.5,
            ),
          ),
          child: isCompleted
              ? const Icon(Icons.check, size: 12, color: Colors.white)
              : null,
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: isCompleted || isActive ? const Color(0xff4CAF50) : Colors.grey[400],
          ),
        ),
      ],
    );
  }

  Widget _buildDottedLine(bool isActive) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(
              6,
              (_) => Container(
                    width: 3,
                    height: 3,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isActive ? const Color(0xff4CAF50) : Colors.grey[300],
                    ),
                  )),
        ),
      ),
    );
  }

  // 3. Folder and flying documents illustration image
  Widget _buildFolderIllustration() {
    return Center(
      child: Image.asset(
        "assets/images/register_logo.png",
        height: 120,
        fit: BoxFit.contain,
      ),
    );
  }

  // 4. Custom card wrapper
  Widget _buildStepCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.grey[200]!, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Subtitle (Step tracker)
          Text(
            "Step ${_currentStep + 1} of 3",
            style: GoogleFonts.inter(
              fontSize: 12,
              color: Colors.grey[400],
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          // Form card title
          Text(
            _currentStep == 2 ? "Profile" : (_currentStep == 0 ? "Profile" : "Address"),
            style: GoogleFonts.radioCanada(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 20),

          // Active Form Page
          if (_currentStep == 0) _buildProfileForm(),
          if (_currentStep == 1) _buildAddressForm(),
          if (_currentStep == 2) _buildBankForm(),

        ],
      ),
    );
  }

  // Next Action Button (Separated from form card)
  Widget _buildNextButton() {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: _nextStep,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xffE53950),
          shape: const StadiumBorder(),
          elevation: 0,
        ),
        child: Text(
          "Next",
          style: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  // PROFILE FORM (Step 1)
  Widget _buildProfileForm() {
    return Form(
      key: _profileFormKey,
      child: Column(
        children: [
          _buildTextField(
            controller: _nameController,
            hintText: "Name *",
            validator: (v) => v!.isEmpty ? "Enter your name" : null,
          ),
          const SizedBox(height: 12),
          _buildDropdownField(
            controller: _genderController,
            hintText: "Gender *",
            options: ["Male", "Female", "Other"],
            title: "Select Gender",
            validator: (v) => v!.isEmpty ? "Select gender" : null,
          ),
          const SizedBox(height: 12),
          _buildTextField(
            controller: _phoneController,
            hintText: "Phone Number *",
            keyboardType: TextInputType.phone,
            validator: (v) => v!.isEmpty ? "Enter phone number" : null,
          ),
          const SizedBox(height: 12),
          _buildTextField(
            controller: _emailController,
            hintText: "Email *",
            keyboardType: TextInputType.emailAddress,
            validator: (v) => v!.isEmpty ? "Enter email" : null,
          ),
          const SizedBox(height: 12),
          _buildTextField(
            controller: _vehicleNoController,
            hintText: "Vehicle Number *",
            validator: (v) => v!.isEmpty ? "Enter vehicle number" : null,
          ),
          const SizedBox(height: 12),
          _buildDropdownField(
            controller: _vehicleTypeController,
            hintText: "Vehicle Type *",
            options: ["Van", "Pickup Truck", "Heavy Truck"],
            title: "Select Vehicle Type",
            validator: (v) => v!.isEmpty ? "Select vehicle type" : null,
          ),
        ],
      ),
    );
  }

  // ADDRESS FORM (Step 2)
  Widget _buildAddressForm() {
    return Form(
      key: _addressFormKey,
      child: Column(
        children: [
          _buildTextField(
            controller: _streetController,
            hintText: "Street / Road name *",
            validator: (v) => v!.isEmpty ? "Enter street name" : null,
          ),
          const SizedBox(height: 12),
          _buildTextField(
            controller: _areaController,
            hintText: "Area / Locality *",
            validator: (v) => v!.isEmpty ? "Enter area/locality" : null,
          ),
          const SizedBox(height: 12),
          _buildTextField(
            controller: _cityController,
            hintText: "City / Town *",
            validator: (v) => v!.isEmpty ? "Enter city" : null,
          ),
          const SizedBox(height: 12),
          _buildTextField(
            controller: _stateController,
            hintText: "State *",
            validator: (v) => v!.isEmpty ? "Enter state" : null,
          ),
          const SizedBox(height: 12),
          _buildTextField(
            controller: _pincodeController,
            hintText: "Pincode *",
            keyboardType: TextInputType.number,
            validator: (v) => v!.isEmpty ? "Enter pincode" : null,
          ),
          const SizedBox(height: 12),
          _buildTextField(
            controller: _countryController,
            hintText: "Country *",
            validator: (v) => v!.isEmpty ? "Enter country" : null,
          ),
        ],
      ),
    );
  }

  // BANK FORM (Step 3)
  Widget _buildBankForm() {
    return Form(
      key: _bankFormKey,
      child: Column(
        children: [
          _buildTextField(
            controller: _bankNameController,
            hintText: "Bank Name *",
            validator: (v) => v!.isEmpty ? "Enter bank name" : null,
          ),
          const SizedBox(height: 12),
          _buildTextField(
            controller: _accNoController,
            hintText: "Account Number *",
            keyboardType: TextInputType.number,
            validator: (v) => v!.isEmpty ? "Enter account number" : null,
          ),
          const SizedBox(height: 12),
          _buildTextField(
            controller: _confirmAccNoController,
            hintText: "Confirm Account Number *",
            keyboardType: TextInputType.number,
            validator: (v) {
              if (v!.isEmpty) return "Confirm account number";
              if (v != _accNoController.text) return "Account numbers do not match";
              return null;
            },
          ),
          const SizedBox(height: 12),
          _buildTextField(
            controller: _ifscController,
            hintText: "IFSC Code *",
            validator: (v) => v!.isEmpty ? "Enter IFSC code" : null,
          ),
        ],
      ),
    );
  }

  Widget _buildDocumentUploadLayout() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Upload Documents",
          style: GoogleFonts.radioCanada(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          "Upload the required documents to verify your profile",
          style: GoogleFonts.inter(
            fontSize: 13,
            color: Colors.grey[600],
            height: 1.3,
          ),
        ),
        const SizedBox(height: 24),

        _buildUploadCard(
          title: "Photo of your PAN card *",
          defaultCardText: "all details are clearly visible",
          fileName: _panFile,
          onTap: () => _pickDocument("PAN Card", (f) => _panFile = f),
        ),
        const SizedBox(height: 20),
        _buildUploadCard(
          title: "Photo of your Aadhaar card *",
          defaultCardText: "all details are clearly visible",
          fileName: _aadhaarFile,
          onTap: () => _pickDocument("Aadhaar Card", (f) => _aadhaarFile = f),
        ),
        const SizedBox(height: 20),
        _buildUploadCard(
          title: "Photo of your Bank Passbook *",
          defaultCardText: "account details are clearly visible",
          fileName: _bankPassbookFile,
          onTap: () => _pickDocument("Bank Passbook", (f) => _bankPassbookFile = f),
        ),
        const SizedBox(height: 20),
        _buildUploadCard(
          title: "Photo of your Driving License *",
          defaultCardText: "all details are clearly visible",
          fileName: _drivingLicenseFile,
          onTap: () => _pickDocument("Driving License", (f) => _drivingLicenseFile = f),
        ),
        const SizedBox(height: 20),
        _buildUploadCard(
          title: "Photo of your RC Book *",
          defaultCardText: "all details are clearly visible",
          fileName: _rcBookFile,
          onTap: () => _pickDocument("RC Book", (f) => _rcBookFile = f),
        ),
        const SizedBox(height: 36),

        // Final Submit button
        SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton(
            onPressed: () {
              if (_panFile == null ||
                  _aadhaarFile == null ||
                  _bankPassbookFile == null ||
                  _drivingLicenseFile == null ||
                  _rcBookFile == null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Please upload all required documents"),
                    backgroundColor: Colors.redAccent,
                  ),
                );
                return;
              }
              setState(() {
                _currentStep = 4;
              });
              Future.delayed(const Duration(milliseconds: 1500), () {
                if (mounted && _currentStep == 4) {
                  setState(() {
                    _currentStep = 5;
                  });
                }
              });
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xffE53950),
              shape: const StadiumBorder(),
              elevation: 0,
            ),
            child: Text(
              "Submit",
              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Document upload item card helper
  Widget _buildUploadCard({
    required String title,
    required String defaultCardText,
    required String? fileName,
    required VoidCallback onTap,
  }) {
    final hasAsterisk = title.endsWith(" *");
    final titleBase = hasAsterisk ? title.substring(0, title.length - 2) : title;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              titleBase,
              style: GoogleFonts.radioCanada(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            if (hasAsterisk)
              Text(
                " *",
                style: GoogleFonts.radioCanada(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xffE53950),
                ),
              ),
          ],
        ),
        const SizedBox(height: 10),

        // Dashed border card
        GestureDetector(
          onTap: onTap,
          child: CustomPaint(
            painter: DashedRectPainter(
              color: const Color(0xffF4A8B2),
            ),
            child: Container(
              width: double.infinity,
              height: 130,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    "assets/images/upload_icon.png",
                    height: 40,
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    fileName ?? defaultCardText,
                    style: GoogleFonts.inter(
                      fontSize: 11,
                      color: fileName != null ? const Color(0xff4CAF50) : Colors.grey[400],
                      fontWeight: fileName != null ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Upload Button
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: const Color(0xffF4A8B2), width: 1.5),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.camera_alt_outlined, size: 14, color: Color(0xffE53950)),
                        const SizedBox(width: 6),
                        Text(
                          fileName == null ? "Upload Photo" : "Uploaded",
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xffE53950),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Global field builders
  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    TextInputType keyboardType = TextInputType.text,
    required String? Function(String?) validator,
  }) {
    final hasAsterisk = hintText.endsWith(" *");
    final labelBase = hasAsterisk ? hintText.substring(0, hintText.length - 2) : hintText;

    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      style: GoogleFonts.inter(fontSize: 14, color: Colors.black87),
      decoration: InputDecoration(
        label: RichText(
          text: TextSpan(
            text: labelBase,
            style: GoogleFonts.inter(color: Colors.grey[400], fontSize: 14),
            children: hasAsterisk
                ? const [
                    TextSpan(
                      text: " *",
                      style: TextStyle(color: Color(0xffE53950), fontWeight: FontWeight.bold),
                    ),
                  ]
                : null,
          ),
        ),
        floatingLabelBehavior: FloatingLabelBehavior.never,
        fillColor: Colors.white,
        filled: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey[300]!, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xffE53950), width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.red, width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.red, width: 1.5),
        ),
      ),
    );
  }

  Widget _buildDropdownField({
    required TextEditingController controller,
    required String hintText,
    required List<String> options,
    required String title,
    required String? Function(String?) validator,
  }) {
    final hasAsterisk = hintText.endsWith(" *");
    final labelBase = hasAsterisk ? hintText.substring(0, hintText.length - 2) : hintText;

    return PopupMenuButton<String>(
      onSelected: (String value) {
        setState(() {
          controller.text = value;
        });
      },
      itemBuilder: (BuildContext context) {
        return options.map((String option) {
          return PopupMenuItem<String>(
            value: option,
            child: Text(
              option,
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ),
          );
        }).toList();
      },
      offset: const Offset(0, 55),
      color: Colors.white,
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey[200]!, width: 1),
      ),
      child: AbsorbPointer(
        child: TextFormField(
          controller: controller,
          validator: validator,
          style: GoogleFonts.inter(fontSize: 14, color: Colors.black87),
          decoration: InputDecoration(
            label: RichText(
              text: TextSpan(
                text: labelBase,
                style: GoogleFonts.inter(color: Colors.grey[400], fontSize: 14),
                children: hasAsterisk
                    ? const [
                        TextSpan(
                          text: " *",
                          style: TextStyle(color: Color(0xffE53950), fontWeight: FontWeight.bold),
                        ),
                      ]
                    : null,
              ),
            ),
            floatingLabelBehavior: FloatingLabelBehavior.never,
            fillColor: Colors.white,
            filled: true,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey[300]!, width: 1),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xffE53950), width: 1.5),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.red, width: 1),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.red, width: 1.5),
            ),
            // Custom red dropdown button suffix icon
            suffixIcon: Container(
              margin: const EdgeInsets.all(6),
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: const Color(0xffE53950),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.keyboard_arrow_down, color: Colors.white, size: 20),
            ),
          ),
        ),
      ),
    );
  }

  // 5. Under Verification Screen Layout (Step 5)
  Widget _buildUnderVerificationLayout() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Your application is under Verification",
          style: GoogleFonts.radioCanada(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          "Account will get activated in 48hrs",
          style: GoogleFonts.inter(
            fontSize: 13,
            color: Colors.grey[500],
          ),
        ),
        const SizedBox(height: 24),

        _buildVerificationStatusCard("Personal Information", onTap: () => setState(() => _currentStep = 0)),
        const SizedBox(height: 12),
        _buildVerificationStatusCard("Aadhaar Card", onTap: () => setState(() => _currentStep = 3)),
        const SizedBox(height: 12),
        _buildVerificationStatusCard("Bank Details", onTap: () => setState(() => _currentStep = 2)),
        const SizedBox(height: 12),
        _buildVerificationStatusCard("Driving License", onTap: () => setState(() => _currentStep = 3)),
        const SizedBox(height: 12),
        _buildVerificationStatusCard("RC Book", onTap: () => setState(() => _currentStep = 3)),
        const SizedBox(height: 24),

        Center(
          child: Image.asset(
            "assets/images/verification_image.png",
            height: 160,
            fit: BoxFit.contain,
          ),
        ),
        const SizedBox(height: 16),

        Center(
          child: GestureDetector(
            onTap: () {
              setState(() => _currentStep = 5);
            },
            child: Text(
              "I already have an Support Agent Code",
              style: GoogleFonts.radioCanada(
                color: Colors.black54,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildVerificationStatusCard(String title, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey[200]!, width: 1.5),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.radioCanada(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.check, color: Color(0xff4CAF50), size: 14),
                    const SizedBox(width: 4),
                    Text(
                      "Document Successful",
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        color: const Color(0xff4CAF50),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Icon(Icons.chevron_right, color: Colors.grey[400]),
          ],
        ),
      ),
    );
  }

  // 6. Registration Complete Screen Layout (Step 6)
  Widget _buildRegistrationCompleteLayout() {
    return Column(
      children: [
        const SizedBox(height: 40),
        Center(
          child: Container(
            width: 80,
            height: 80,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xff4CAF50),
            ),
            child: const Icon(Icons.check, color: Colors.white, size: 48),
          ),
        ),
        const SizedBox(height: 32),

        Text(
          "Your registration is complete.",
          textAlign: TextAlign.center,
          style: GoogleFonts.radioCanada(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 12),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            "Your profile has been submitted and is under review. Once approved, you can go online and start accepting delivery requests.",
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 13,
              color: Colors.grey[500],
              height: 1.4,
            ),
          ),
        ),
        const SizedBox(height: 48),

        SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xffE53950),
              shape: const StadiumBorder(),
              elevation: 0,
            ),
            child: Text(
              "Continue to Login",
              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// 6. Custom Dashed Border Painter for Document Upload Grid
class DashedRectPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double gap;
  final double dashWidth;

  DashedRectPainter({
    this.color = const Color(0xffF4A8B2),
    this.strokeWidth = 1.0,
    this.gap = 4.0,
    this.dashWidth = 5.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final path = Path()
      ..addRRect(RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, size.width, size.height),
        const Radius.circular(12),
      ));

    final dashedPath = Path();
    double distance = 0.0;
    bool draw = true;

    for (final metric in path.computeMetrics()) {
      while (distance < metric.length) {
        final len = draw ? dashWidth : gap;
        if (draw) {
          dashedPath.addPath(
            metric.extractPath(distance, distance + len),
            Offset.zero,
          );
        }
        distance += len;
        draw = !draw;
      }
    }
    canvas.drawPath(dashedPath, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
