import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/contact_provider.dart';
import '../widgets/contact_tile.dart';
import 'add_edit_contact_screen.dart';
import 'dashboard_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  String search = "";
  String filterGroup = "All";

  @override
  void initState() {
    super.initState();

    Future.microtask(() =>
        Provider.of<ContactProvider>(context, listen: false).loadContacts());
  }

  @override
  Widget build(BuildContext context) {

    final provider = Provider.of<ContactProvider>(context);

    final contacts = provider.contacts.where((c){

      final matchSearch =
          c.name.toLowerCase().contains(search.toLowerCase());

      final matchGroup =
          filterGroup == "All" || c.groupName == filterGroup;

      return matchSearch && matchGroup;

    }).toList();

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Contacts",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),

        actions: [

          IconButton(
            icon: const Icon(Icons.bar_chart),
            onPressed: (){
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DashboardScreen(),
                ),
              );
            },
          )

        ],
      ),

      body: Column(

        children: [

          /// SEARCH
          Padding(
            padding: const EdgeInsets.all(12),

            child: TextField(

              decoration: InputDecoration(

                hintText: "Search contacts",

                prefixIcon: const Icon(Icons.search,color:Colors.red),

                filled: true,
                fillColor: Colors.red.shade50,

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),

              ),

              onChanged:(v){
                setState(() {
                  search = v;
                });
              },

            ),
          ),

          /// FILTER
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),

            child: DropdownButtonFormField(

              value: filterGroup,

              items: ["All","Friend","Work","Family"]
                  .map((e)=>DropdownMenuItem(
                        value:e,
                        child:Text(e),
                      ))
                  .toList(),

              decoration: InputDecoration(
                labelText: "Filter Group",
                filled: true,
                fillColor: Colors.red.shade50,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),

              onChanged:(v){
                setState(() {
                  filterGroup = v!;
                });
              },

            ),
          ),

          const SizedBox(height:10),

          /// LIST
          Expanded(

            child: contacts.isEmpty
                ? const Center(
                    child: Text(
                      "No Contacts",
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.grey,
                      ),
                    ),
                  )

                : ListView.builder(

                    itemCount: contacts.length,

                    itemBuilder:(context,index){

                      final c = contacts[index];

                      return ContactTile(contact: c);

                    },

                  ),

          )

        ],

      ),

      /// ADD BUTTON
      floatingActionButton: FloatingActionButton(

        backgroundColor: Colors.red,

        child: const Icon(Icons.add),

        onPressed:() async {

          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddEditContactScreen(),
            ),
          );

          /// 🔥 reload หลังกลับมา
          Provider.of<ContactProvider>(context, listen:false)
              .loadContacts();

        },

      ),

    );

  }

}