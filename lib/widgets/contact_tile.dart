import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/contact_provider.dart';
import '../models/contact.dart';
import '../screens/add_edit_contact_screen.dart';

class ContactTile extends StatelessWidget {

  final Contact contact;

  const ContactTile({super.key,required this.contact});

  @override
  Widget build(BuildContext context) {

    final provider = Provider.of<ContactProvider>(context,listen:false);

    return Dismissible(

      key: UniqueKey(),

      background: Container(
        color: Colors.red,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right:20),
        child: const Icon(Icons.delete,color:Colors.white),
      ),

      onDismissed:(direction){

        provider.deleteContact(contact.id!);

        ScaffoldMessenger.of(context).showSnackBar(

          const SnackBar(
            content: Text("ลบรายชื่อสำเร็จ"),
            backgroundColor: Colors.red,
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

          icon: const Icon(Icons.edit,color:Colors.orange),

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