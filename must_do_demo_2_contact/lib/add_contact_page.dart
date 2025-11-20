import 'package:flutter/material.dart';

import 'contact_list_page.dart';

class AddContactPage extends StatefulWidget {
  const AddContactPage({super.key});

  @override
  State<AddContactPage> createState() => _AddContactPageState();
}

class _AddContactPageState extends State<AddContactPage> {

  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  void saveContact() {
    final name = nameController.text;
    final phone = phoneController.text;
    if (name.isNotEmpty && phone.isNotEmpty) {
      final contact = ContactModel(name: name, phone: phone);
      Navigator.pop(context, contact);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('添加联系人')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: '姓名'),
            ),
            TextField(
              controller: phoneController,
              decoration: const InputDecoration(labelText: '手机号'),
            ),
            ElevatedButton(
              onPressed: () {
                saveContact();
              },
              child: const Text('添加'),
            ),
          ],
        ),
      ),
    );
  }
}
