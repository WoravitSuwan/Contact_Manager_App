import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/contact_provider.dart';
import '../models/contact.dart';
import '../screens/add_edit_contact_screen.dart';

class ContactTile extends StatelessWidget {

  final Contact contact;

  ContactTile({required this.contact});

  @override
  Widget build(BuildContext context) {

    final provider = Provider.of<ContactProvider>(context);

    return Dismissible(

      key: Key(contact.id.toString()),

      background: Container(
        color: Colors.red,
        alignment: Alignment.centerRight,
        padding: EdgeInsets.only(right:20),
        child: Icon(Icons.delete,color:Colors.white),
      ),

      onDismissed:(direction){

        provider.deleteContact(contact.id!);

        ScaffoldMessenger.of(context).showSnackBar(

          SnackBar(
            content: Text("ลบรายชื่อสำเร็จ 🗑"),
            backgroundColor: Colors.red,
            duration: Duration(seconds: 2),
          ),

        );

      },

      child: ListTile(

        leading: CircleAvatar(
          radius: 24,
          child: Text(contact.name[0].toUpperCase()),
        ),

        title: Text(contact.name),

        subtitle: Text(contact.phone),

        trailing: IconButton(

          icon: Icon(Icons.edit,color:Colors.orange),

          onPressed:(){

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => AddEditContactScreen(contact: contact),
              ),
            );

          },

        ),

      ),

    );

  }

}