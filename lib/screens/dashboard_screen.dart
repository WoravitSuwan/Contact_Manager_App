import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../providers/contact_provider.dart';

class DashboardScreen extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    final contacts = Provider.of<ContactProvider>(context).contacts;

    int friends = contacts.where((c)=>c.groupName=="Friend").length;
    int work = contacts.where((c)=>c.groupName=="Work").length;
    int family = contacts.where((c)=>c.groupName=="Family").length;

    return Scaffold(

      appBar: AppBar(title: Text("Dashboard")),

      body: Padding(

        padding: EdgeInsets.all(20),

        child: PieChart(

          PieChartData(

            sections: [

              PieChartSectionData(
                value: friends.toDouble(),
                title: "Friends\n$friends",
                color: Colors.blue,
                radius: 100,
                titleStyle: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              PieChartSectionData(
                value: work.toDouble(),
                title: "Work\n$work",
                color: Colors.orange,
                radius: 100,
                titleStyle: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              PieChartSectionData(
                value: family.toDouble(),
                title: "Family\n$family",
                color: Colors.green,
                radius: 100,
                titleStyle: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

            ],

          ),

        ),

      ),

    );

  }

}