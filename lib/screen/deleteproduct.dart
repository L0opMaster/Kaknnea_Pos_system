import 'package:flutter/material.dart';

class Deleteproduct extends StatelessWidget {
  const Deleteproduct({super.key});

  @override
  Widget build(BuildContext context) {
    var media = MediaQuery.of(context).size;
    return Dialog(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Delete Product',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Icons.cancel_outlined),
                ),
              ],
            ),
            SizedBox(height: 10),
            Text('Remove product by id'),
            SizedBox(height: 15),
            Row(
              children: [
                SizedBox(width: media.width * 0.1, child: Text('ID :')),
                Expanded(
                  child: Container(
                    child: TextField(
                      decoration: InputDecoration(
                        suffixIcon: Icon(Icons.arrow_drop_down),
                        label: Text('ID'),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 15),
            Row(
              children: [
                SizedBox(
                  width: media.width * 0.25,
                  child: Text('Product title :'),
                ),
                Expanded(
                  child: Container(
                    child: TextField(
                      decoration: InputDecoration(
                        label: Text('ID'),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 15),
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: 'Note :  ',
                    style: TextStyle(color: Colors.blue),
                  ),
                  TextSpan(
                    text:
                        'Please, kindly remind you carefully before delete any product',
                  ),
                ],
              ),
            ),
            SizedBox(height: 15),
            Center(
              child: ElevatedButton(onPressed: () {}, child: Text('Deleted')),
            ),
          ],
        ),
      ),
    );
  }
}
