import 'package:delivery_partner/view/Support_agent_login/sos/view/emergency_contact.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ContactFormPage extends StatefulWidget {
  final int? editIndex;
  const ContactFormPage({super.key, this.editIndex});

  @override
  State<ContactFormPage> createState() => _ContactFormPageState();
}

class _ContactFormPageState extends State<ContactFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  String? _selectedRelation;

  @override
  void initState() {
    super.initState();
    if (widget.editIndex != null) {
      final EmergencyContactController contactController =
          Get.find<EmergencyContactController>();
      final contact = contactController.contacts[widget.editIndex!];
      _nameController.text = contact.name;
      _phoneController.text = contact.phone;
      _selectedRelation = contact.relation;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Widget _buildFieldLabel(String label) {
    return Text.rich(
      TextSpan(
        text: label,
        style: const TextStyle(
          color: Color(0xFF94A3B8), // slate-400
          fontFamily: 'Inter',
          fontSize: 14,
        ),
        children: const [
          TextSpan(
            text: ' *',
            style: TextStyle(
              color: Color(0xFFDC3A4C), // red asterisk
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final EmergencyContactController contactController =
        Get.find<EmergencyContactController>();

    final borderStyle = OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(
        color: Colors.grey.shade300,
        width: 1,
      ),
    );

    final focusedBorderStyle = OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(
        color: Color(0xFFDC3A4C),
        width: 1.5,
      ),
    );

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFFDC3A4C),
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Get.back(),
        ),
        title: const Text(
          'Contact Form',
          style: TextStyle(
            color: Colors.white,
            fontFamily: 'Inter',
            fontWeight: FontWeight.w700,
            fontSize: 20,
          ),
        ),
        actions: [
          GestureDetector(
            onTap: () => Get.back(),
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
              width: 36,
              height: 36,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.close,
                color: Color(0xFFDC3A4C),
                size: 18,
              ),
            ),
          )
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Contact Details',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w700,
                    fontSize: 18,
                    color: Color(0xFF1E293B),
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 16,
                        color: Colors.black.withValues(alpha: 0.05),
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      // Camera Icon / Avatar selector
                      Container(
                        width: 90,
                        height: 90,
                        decoration: const BoxDecoration(
                          color: Color(0xFFDC3A4C),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.camera_alt_outlined,
                          color: Colors.white,
                          size: 36,
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Profile Photo',
                        style: TextStyle(
                          color: Color(0xFF1E293B),
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Name Field
                      TextFormField(
                        controller: _nameController,
                        style: const TextStyle(color: Colors.black, fontFamily: 'Inter', fontSize: 15),
                        decoration: InputDecoration(
                          label: _buildFieldLabel('Name'),
                          floatingLabelBehavior: FloatingLabelBehavior.never,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                          border: borderStyle,
                          enabledBorder: borderStyle,
                          focusedBorder: focusedBorderStyle,
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter a name';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      // Relation Field
                      DropdownButtonFormField<String>(
                        initialValue: _selectedRelation,
                        dropdownColor: Colors.white,
                        style: const TextStyle(color: Colors.black, fontFamily: 'Inter', fontSize: 15),
                        icon: const SizedBox.shrink(), // hide standard arrow
                        decoration: InputDecoration(
                          label: _buildFieldLabel('Relation'),
                          floatingLabelBehavior: FloatingLabelBehavior.never,
                          contentPadding: const EdgeInsets.only(left: 16, top: 14, bottom: 14),
                          border: borderStyle,
                          enabledBorder: borderStyle,
                          focusedBorder: focusedBorderStyle,
                          suffixIcon: Container(
                            width: 48,
                            decoration: const BoxDecoration(
                              color: Color(0xFFDC3A4C),
                              borderRadius: BorderRadius.only(
                                topRight: Radius.circular(10),
                                bottomRight: Radius.circular(10),
                              ),
                            ),
                            child: const Icon(
                              Icons.keyboard_arrow_down,
                              color: Colors.white,
                              size: 24,
                            ),
                          ),
                          suffixIconConstraints: const BoxConstraints(
                            minWidth: 48,
                            minHeight: 48,
                          ),
                        ),
                        items: const [
                          DropdownMenuItem(value: 'Father', child: Text('Father')),
                          DropdownMenuItem(value: 'Mother', child: Text('Mother')),
                          DropdownMenuItem(value: 'Brother', child: Text('Brother')),
                          DropdownMenuItem(value: 'Sister', child: Text('Sister')),
                          DropdownMenuItem(value: 'Husband', child: Text('Husband')),
                          DropdownMenuItem(value: 'Wife', child: Text('Wife')),
                          DropdownMenuItem(value: 'Friend', child: Text('Friend')),
                          DropdownMenuItem(value: 'Relative', child: Text('Relative')),
                          DropdownMenuItem(value: 'Guardian', child: Text('Guardian')),
                          DropdownMenuItem(value: 'Other', child: Text('Other')),
                        ],
                        onChanged: (value) {
                          setState(() {
                            _selectedRelation = value;
                          });
                        },
                        validator: (value) {
                          if (value == null) {
                            return 'Please select a relation';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      // Mobile Number Field
                      TextFormField(
                        controller: _phoneController,
                        style: const TextStyle(color: Colors.black, fontFamily: 'Inter', fontSize: 15),
                        keyboardType: TextInputType.phone,
                        decoration: InputDecoration(
                          label: _buildFieldLabel('Mobile Number'),
                          floatingLabelBehavior: FloatingLabelBehavior.never,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                          border: borderStyle,
                          enabledBorder: borderStyle,
                          focusedBorder: focusedBorderStyle,
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter a mobile number';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 24),

                      // Save Button (Align to bottom right inside the card)
                      Align(
                        alignment: Alignment.centerRight,
                        child: ElevatedButton(
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              if (widget.editIndex != null) {
                                contactController.editContact(
                                  index: widget.editIndex!,
                                  name: _nameController.text.trim(),
                                  relation: _selectedRelation!,
                                  phone: _phoneController.text.trim(),
                                );
                              } else {
                                contactController.addContact(
                                  name: _nameController.text.trim(),
                                  relation: _selectedRelation!,
                                  phone: _phoneController.text.trim(),
                                );
                              }
                              Get.back();
                              Get.snackbar(
                                'Success',
                                widget.editIndex != null
                                    ? 'Contact updated successfully'
                                    : 'Contact added successfully',
                                snackPosition: SnackPosition.BOTTOM,
                                backgroundColor: Colors.green,
                                colorText: Colors.white,
                              );
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFDC3A4C),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            minimumSize: const Size(100, 42), // Small button size override
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text(
                            'Save',
                            style: TextStyle(
                              color: Colors.white,
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),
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
    );
  }
}
