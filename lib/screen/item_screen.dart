import 'package:flutter/material.dart';
import 'package:pos_system/data/data.dart';
import 'package:pos_system/screen/addproduct.dart';
import 'package:pos_system/screen/deleteproduct.dart';
import 'package:pos_system/screen/updateproduct.dart';
import 'package:pos_system/widgets/table_widget.dart';

class ItemScreen extends StatefulWidget {
  const ItemScreen({super.key});

  @override
  State<ItemScreen> createState() => _ItemScreenState();
}

class _ItemScreenState extends State<ItemScreen> {
  final ImageItem data = ImageItem();
  String selectedCategories = "All";
  final List<String> categories = ["All", "Food", "Drink"];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 10),
          Center(child: _buildSelectCategories()),
          SizedBox(height: 25),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Section Control Product', style: TextStyle(fontSize: 25)),
                SizedBox(height: 10),
                _buildCRUDBottom(),
              ],
            ),
          ),
          SizedBox(height: 20),
          if (selectedCategories == 'All')
            SizedBox(
              // height: 300,
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: TableWidget(item: data.items),
                ),
              ),
            ),

          if (selectedCategories == 'Food')
            SizedBox(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: TableWidget(item: data.food),
              ),
            ),
          if (selectedCategories == 'Drink')
            SizedBox(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: TableWidget(item: data.drink),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildCRUDBottom() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        ElevatedButton(
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  Addproduct(title: 'Add Product', labelButon: 'Save'),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: Text('Add Product'),
          ),
        ),
        ElevatedButton(
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  Updateproduct(title: 'Update Product', labelButon: 'Update'),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: Text('Update'),
          ),
        ),
        ElevatedButton(
          onPressed: () => showDialog(
            context: context,
            barrierDismissible: true,
            builder: (context) => Deleteproduct(),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: Text('Deleted'),
          ),
        ),
      ],
    );
  }

  Widget _buildSelectCategories() {
    return Wrap(
      spacing: 15,
      children: categories.map((cat) {
        bool isSelected = selectedCategories == cat;
        return FilterChip(
          checkmarkColor: Colors.white,
          selectedColor: Color(0xFFFA6400),
          iconTheme: IconThemeData(color: Colors.white),
          label: SizedBox(
            width: isSelected ? 80 : 60,
            child: Center(
              child: Text(
                cat,
                style: TextStyle(
                  fontSize: 15,
                  color: isSelected == true ? Colors.white : Colors.black,
                ),
              ),
            ),
          ),
          selected: selectedCategories == cat,
          onSelected: (value) {
            setState(() {
              selectedCategories = cat;
            });
          },
        );
      }).toList(),
    );
  }
}
