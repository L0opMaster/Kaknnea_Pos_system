import 'package:flutter/material.dart';
import 'package:pos_system/data/data.dart';
import 'package:pos_system/screen/cash_screen.dart';

class SaleMode extends StatefulWidget {
  const SaleMode({super.key});

  @override
  State<SaleMode> createState() => _SaleModeState();
}

class _SaleModeState extends State<SaleMode> {
  String selected = 'All';
  final ImageItem data = ImageItem();
  List<Map<String, dynamic>> get foods => data.food;
  List<Map<String, dynamic>> get all => data.items;
  List<Map<String, dynamic>> get drinks => data.drink;
  final List<String> category = ['All', 'Food', 'Drink'];
  @override
  Widget build(BuildContext context) {
    var media = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(title: Text('Sale Mode')),
      body: SingleChildScrollView(
        physics: NeverScrollableScrollPhysics(),

        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                children: [
                  SizedBox(height: 10),
                  Wrap(
                    spacing: 5,
                    children: category.map((category) {
                      bool isSelected = selected == category;
                      return FilterChip(
                        checkmarkColor: Colors.white,
                        side: BorderSide.none,
                        selectedColor: isSelected
                            ? Color(0xFFFA6400)
                            : Colors.white,
                        label: Text(
                          category,
                          style: TextStyle(
                            color: isSelected ? Colors.white : Colors.black,
                          ),
                        ),
                        selected: selected == category,
                        onSelected: (value) {
                          setState(() {
                            selected = category;
                          });
                        },
                      );
                    }).toList(),
                  ),
                  if (selected == 'All')
                    SafeArea(child: _buildGridCategory(media, all)),
                  if (selected == 'Food')
                    SafeArea(child: _buildGridCategory(media, foods)),
                  if (selected == 'Drink')
                    SafeArea(child: _buildGridCategory(media, drinks)),
                ],
              ),
            ),
            Column(
              children: [
                Container(
                  width: 180,
                  height: media.height * 0.7,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Color.fromARGB(
                          118,
                          102,
                          102,
                          102,
                        ).withOpacity(0.74),
                        offset: Offset(0, 0),
                        blurRadius: 5,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      SizedBox(
                        height: media.height * 0.05,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 5.0),
                              child: Text(
                                'Ticket',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                            ),
                            Row(
                              children: [
                                Icon(Icons.person_search),
                                Icon(Icons.more_vert),
                              ],
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: media.height * 0.65,
                        child: ListView.builder(
                          // physics: NeverScrollableScrollPhysics(),
                          // shrinkWrap: true,
                          itemCount: 200,
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: EdgeInsets.only(bottom: 2, left: 3),
                              child: Container(
                                color: Colors.black12,
                                child: Row(
                                  children: [
                                    Text('1X'),
                                    Expanded(
                                      child: Padding(
                                        padding: const EdgeInsets.only(
                                          left: 8.0,
                                        ),
                                        child: Text('Burger'),
                                      ),
                                    ),
                                    Expanded(child: Text('10 \$')),
                                    Padding(
                                      padding: const EdgeInsets.only(
                                        right: 5.0,
                                      ),
                                      child: Icon(
                                        Icons.delete,
                                        color: Colors.red,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                SafeArea(
                  child: Container(
                    width: 180,
                    height: media.height * 0.3,
                    decoration: BoxDecoration(color: Colors.white),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                            top: 10.0,
                            left: 5,
                            right: 5,
                          ),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Tax :',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text('2.5%'),
                                ],
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Amount :',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text('2333 \$'),
                                ],
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Total :',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text('10000 \$'),
                                ],
                              ),
                            ],
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 5.0,
                            vertical: 5,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              ElevatedButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => CashScreen(),
                                    ),
                                  );
                                },
                                child: Text('Cash'),
                              ),
                              ElevatedButton(
                                onPressed: () {},
                                child: Text('Bank'),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Container _buildGridCategory(
    Size media,
    List<Map<String, dynamic>> category,
  ) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(15)),
      width: double.infinity,
      height: media.height,
      child: GridView.builder(
        itemCount: category.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.75,
        ),
        itemBuilder: (context, index) {
          final item = category[index];
          return Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                SizedBox(
                  height: 60,
                  width: double.infinity,
                  child: Image.network(
                    item['image'],
                    errorBuilder: (context, error, stackTrace) {
                      return Center(
                        child: Icon(Icons.broken_image_outlined, size: 30),
                      );
                    },
                    height: 60,
                    fit: BoxFit.cover,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 3, horizontal: 5),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        item['title'],
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text('Price: ${item['price']} \$'),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.all(0),
                          maximumSize: Size(100, 40),
                        ),
                        onPressed: () {},
                        child: Text('Add'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
