import 'package:flutter/material.dart';
import 'contact_list_page.dart';
class ContactDetail extends StatefulWidget {

  final ContactModel contact;

  const ContactDetail({super.key, required this.contact});

  @override
  State<ContactDetail> createState() => _ContactDetailState();
}

class _ContactDetailState extends State<ContactDetail> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('联系人详情')),
      body: Center(
        child: Column(
          children: [
            Text("我是详情，下面的数据是传进来的"),
            Text('姓名：${widget.contact.name}'),
            Text('手机号：${widget.contact.phone}'),
          ],
        ),
      ),
    );
  }
}
