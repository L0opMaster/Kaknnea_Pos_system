import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:pos_system/screen/item_screen.dart';
import 'package:pos_system/screen/report_screen.dart';
import 'package:pos_system/screen/sale_mode.dart';
import 'package:pos_system/screen/sale_screen.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? selectValue = 'Item';

  final List<Map<String, dynamic>> item = [
    {'lable': 'Item'},
    {'lable': 'Sale'},
    {'lable': 'Report'},
  ];
  @override
  Widget build(BuildContext context) {
    var media = MediaQuery.of(context).size;
    return Scaffold(
      floatingActionButton: selectValue == 'Sale'
          ? SizedBox(
              width: 70,
              height: 70,
              child: FloatingActionButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SaleMode()),
                  );
                },
                shape: CircleBorder(),
                backgroundColor: Color(0xFFFA6400),
                highlightElevation: 0,
                elevation: 2,
                child: Center(
                  child: Icon(
                    Icons.store_mall_directory_outlined,
                    color: Colors.white,
                    size: 30,
                  ),
                ),
              ),
            )
          : null,
      appBar: AppBar(
        actions: [
          Icon(Icons.notifications, size: 25),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Icon(Icons.search, size: 25),
          ),
        ],
        centerTitle: true,
        title: Text(
          '$selectValue',
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
        ),
        leading: Padding(
          padding: const EdgeInsets.only(left: 20.0),
          child: DropdownButtonHideUnderline(
            child: DropdownButton2<String>(
              customButton: Icon(Icons.menu, size: 25),
              dropdownStyleData: DropdownStyleData(
                width: 150,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
                offset: Offset(-20, 0),
                padding: EdgeInsets.only(left: 10, right: 10),
              ),
              items: item.map((item) {
                return DropdownMenuItem<String>(
                  value: item['lable'],
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(item['lable'].toString()),
                      SizedBox(width: 10),
                      if (selectValue == item['lable'])
                        Padding(
                          padding: const EdgeInsets.only(bottom: 5.0),
                          child: Icon(Icons.check, color: Colors.green),
                        ),
                    ],
                  ),
                );
              }).toList(),
              value: selectValue,
              onChanged: (value) => setState(() {
                selectValue = value;
              }),
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: selectValue == 'Item'
            ? ItemScreen()
            : selectValue == 'Report'
            ? ReportScreen()
            : selectValue == 'Sale'
            ? SaleScreen()
            : Text('Me'),
      ),
    );
  }
}
