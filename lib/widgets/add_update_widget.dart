// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

class AddUpdateWidget extends StatelessWidget {
  final String labelButton;
  const AddUpdateWidget({
    Key? key,
    required this.labelButton,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var media = MediaQuery.of(context).size;
    return Column(
      children: [
        Text('Create New Product', style: TextStyle(fontSize: 25)),
        SizedBox(height: 25),
        _buildTextfield('ID', 'ID', null, media),
        SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Image   :',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(width: 40),
            Container(
              height: 200,
              width: 180,
              decoration: BoxDecoration(
                color: Colors.grey[100],
                border: Border.all(width: 1, color: Colors.grey),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(child: Icon(Icons.add_a_photo, size: 40)),
            ),
            Expanded(child: SizedBox()),
          ],
        ),
        SizedBox(height: 10),
        _buildTextfield(
          'Category',
          'category',
          Icon(Icons.arrow_drop_down),
          media,
        ),
        SizedBox(height: 10),
        _buildTextfield('Title', 'product title', null, media),
        SizedBox(height: 10),
        _buildTextfield('Price', 'product price', null, media),
        SizedBox(height: 25),
        __buildOnsubmit(),
      ],
    );
  }

  ElevatedButton __buildOnsubmit() {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(fixedSize: Size(200, 50)),
      onPressed: () {},
      child: Text(labelButton, style: TextStyle(fontSize: 18)),
    );
  }

  Row _buildTextfield(String label, String labelhint, Icon? icon, Size media) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(
          width: media.width * 0.25,
          child: Text(
            '$label :',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),

        Expanded(
          child: Container(
            color: Colors.grey[100],
            child: TextField(
              decoration: InputDecoration(
                hintText: labelhint,
                suffixIcon: icon,
                border: OutlineInputBorder(
                  borderSide: BorderSide(width: 1, color: Colors.grey),
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
