import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/contact_provider.dart';
import '../models/contact.dart';

class AddEditContactScreen extends StatefulWidget {

  final Contact? contact;

  const AddEditContactScreen({super.key,this.contact});

  @override
  State<AddEditContactScreen> createState() => _AddEditContactScreenState();
}

class _AddEditContactScreenState extends State<AddEditContactScreen> {

  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final statusController = TextEditingController();
  final noteController = TextEditingController();

  String group = "Friend";

  @override
  void initState() {
    super.initState();

    if(widget.contact != null){

      nameController.text = widget.contact!.name;
      phoneController.text = widget.contact!.phone;
      emailController.text = widget.contact!.email;
      statusController.text = widget.contact!.status;
      noteController.text = widget.contact!.note;
      group = widget.contact!.groupName;

    }

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text(widget.contact == null ? "Add Contact" : "Edit Contact"),
      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Form(

          key: _formKey,

          child: ListView(

            children: [

              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: "Name",
                  border: OutlineInputBorder(),
                ),
                validator:(v){
                  if(v==null || v.isEmpty){
                    return "Enter name";
                  }
                  return null;
                },
              ),

              const SizedBox(height:15),

              TextFormField(
                controller: phoneController,
                decoration: const InputDecoration(
                  labelText: "Phone",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height:15),

              TextFormField(
                controller: emailController,
                decoration: const InputDecoration(
                  labelText: "Email",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height:15),

              TextFormField(
                controller: statusController,
                decoration: const InputDecoration(
                  labelText: "Status",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height:15),

              TextFormField(
                controller: noteController,
                decoration: const InputDecoration(
                  labelText: "Note",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height:25),

              const Text(
                "Select Group",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize:16,
                ),
              ),

              const SizedBox(height:10),

              Row(

                mainAxisAlignment: MainAxisAlignment.spaceAround,

                children: [

                  _groupButton("Friend", Icons.person),
                  _groupButton("Work", Icons.work),
                  _groupButton("Family", Icons.family_restroom),

                ],

              ),

              const SizedBox(height:30),

              ElevatedButton(

                child: const Text("Save"),

                onPressed:() async {

                  if(!_formKey.currentState!.validate()) return;

                  final provider =
                  Provider.of<ContactProvider>(context,listen:false);

                  if(widget.contact == null){

                    await provider.addContact(

                      Contact(
                        name: nameController.text,
                        phone: phoneController.text,
                        email: emailController.text,
                        groupName: group,
                        status: statusController.text,
                        note: noteController.text,
                      ),

                    );

                    ScaffoldMessenger.of(context).showSnackBar(

                      const SnackBar(
                        content: Text("เพิ่มรายชื่อสำเร็จ"),
                        backgroundColor: Colors.green,
                      ),

                    );

                  }else{

                    await provider.updateContact(

                      Contact(
                        id: widget.contact!.id,
                        name: nameController.text,
                        phone: phoneController.text,
                        email: emailController.text,
                        groupName: group,
                        status: statusController.text,
                        note: noteController.text,
                      ),

                    );

                    ScaffoldMessenger.of(context).showSnackBar(

                      const SnackBar(
                        content: Text("แก้ไขข้อมูลสำเร็จ"),
                        backgroundColor: Colors.orange,
                      ),

                    );

                  }

                  Navigator.pop(context);

                },

              )

            ],

          ),

        ),

      ),

    );

  }

  Widget _groupButton(String value,IconData icon){

    final selected = group == value;

    return GestureDetector(

      onTap:(){

        setState(() {
          group = value;
        });

      },

      child: Column(

        children: [

          CircleAvatar(

            radius:28,

            backgroundColor:
            selected ? Colors.red : Colors.grey[300],

            child: Icon(
              icon,
              color: selected ? Colors.white : Colors.black54,
            ),

          ),

          const SizedBox(height:5),

          Text(value)

        ],

      ),

    );

  }

}