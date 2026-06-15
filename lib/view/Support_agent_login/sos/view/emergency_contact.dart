import 'package:delivery_partner/view/Support_agent_login/sos/view/contact_form.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EmergencyContactData {
  final String name;
  final String relation;
  final String phone;
  final Color accentColor;

  const EmergencyContactData({
    required this.name,
    required this.relation,
    required this.phone,
    required this.accentColor,
  });
}

class EmergencyContactController extends GetxController {
  final contacts = <EmergencyContactData>[].obs;

  void addContact({
    required String name,
    required String relation,
    required String phone,
  }) {
    contacts.add(
      EmergencyContactData(
        name: name,
        relation: relation,
        phone: phone,
        accentColor: contacts.length % 3 == 0
            ? const Color(0xFFDC3A4C)
            : contacts.length % 3 == 1
                ? const Color(0xFF2563EB)
                : const Color(0xFF16A34A),
      ),
    );
  }

  void editContact({
    required int index,
    required String name,
    required String relation,
    required String phone,
  }) {
    contacts[index] = EmergencyContactData(
      name: name,
      relation: relation,
      phone: phone,
      accentColor: contacts[index].accentColor,
    );
  }

  void removeContact(int index) {
    contacts.removeAt(index);
  }
}

class EmergencyContactPage extends StatelessWidget {
  const EmergencyContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Register or retrieve the controller
    final EmergencyContactController contactController =
        Get.put(EmergencyContactController());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF1E293B)),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: const Text(
          'Emergency Contacts',
          style: TextStyle(
            color: Color(0xFF1E293B),
            fontFamily: 'Inter',
            fontWeight: FontWeight.w700,
            fontSize: 20,
          ),
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // All Contacts row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'All Contacts',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () => Get.to(() => const ContactFormPage()),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFDC3A4C),
                      elevation: 0,
                      minimumSize: const Size(0, 36), // Override global infinite width
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Icon(Icons.add, size: 16, color: Colors.white),
                        SizedBox(width: 4),
                        Text(
                          'Add Contacts',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Reactive contacts list
              Expanded(
                child: Obx(() {
                  if (contactController.contacts.isEmpty) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Spacer(),
                        Center(
                          child: Image.asset(
                            'assets/images/contactpage_image.png',
                            width: MediaQuery.of(context).size.width * 0.8,
                            fit: BoxFit.contain,
                          ),
                        ),
                        const Spacer(),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: ElevatedButton(
                            onPressed: () =>
                                Get.to(() => const ContactFormPage()),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFDC3A4C),
                              minimumSize: const Size(double.infinity, 52),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: const [
                                Icon(
                                  Icons.add,
                                  color: Colors.white,
                                  size: 20,
                                ),
                                SizedBox(width: 8),
                                Text(
                                  'Add Your First Contact',
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 30),
                      ],
                    );
                  }

                  return ListView.separated(
                    padding: EdgeInsets.zero,
                    itemCount: contactController.contacts.length,
                    separatorBuilder: (_, index) => const SizedBox(height: 16),
                    itemBuilder: (context, index) {
                      final contact = contactController.contacts[index];
                      return Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF4F6FC), // Soft blue tint background
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            const CircleAvatar(
                              radius: 24,
                              backgroundColor: Color(0xFFFFECEB),
                              child: Icon(
                                Icons.person,
                                color: Color(0xFFDC3A4C),
                                size: 24,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '${contact.name} (${contact.relation.toLowerCase()})',
                                    style: const TextStyle(
                                      fontFamily: 'Inter',
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF1E293B),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    contact.phone,
                                    style: const TextStyle(
                                      fontFamily: 'Inter',
                                      fontSize: 13,
                                      fontWeight: FontWeight.w500,
                                      color: Color(0xFF64748B),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // Action buttons
                            ElevatedButton(
                              onPressed: () => Get.to(() => ContactFormPage(editIndex: index)),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF22C55E),
                                foregroundColor: Colors.white,
                                elevation: 0,
                                minimumSize: const Size(0, 32),
                                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: const Text(
                                'Edit',
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            ElevatedButton(
                              onPressed: () => contactController.removeContact(index),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFDC3A4C),
                                foregroundColor: Colors.white,
                                elevation: 0,
                                minimumSize: const Size(0, 32),
                                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: const Text(
                                'Delete',
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
