import 'package:flutter/material.dart';
import 'add_contact_page.dart';
import 'contact_detail.dart';

class ContactListPage extends StatefulWidget {
  const ContactListPage({super.key});

  @override
  State<ContactListPage> createState() => _ContactListPageState();
}

class _ContactListPageState extends State<ContactListPage> {
  List<ContactModel> contacts = [];

  void addNewContact() async {
    final result = await Navigator.push(
      context, 
      MaterialPageRoute(builder: (_) =>AddContactPage()),
    );
    if (result != null) {
      setState(() {
        contacts.add(result);
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('联系人列表')),
      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: Icon(Icons.contacts),
            title: Text(contacts[index].name),
            subtitle: Text(contacts[index].phone),
            trailing: Icon(Icons.arrow_circle_right),
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (_) => ContactDetail(contact: contacts[index])));
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(onPressed: addNewContact, child: const Icon(Icons.add),),
    );
  }
}

class ContactModel {
  final String name;
  final String phone;

  ContactModel({required this.name, required this.phone});
}
