import 'package:flutter/material.dart';
import 'package:pos_system/widgets/add_update_widget.dart';

class Addproduct extends StatelessWidget {
  final String title;
  final String? labelButon;
  const Addproduct({super.key, required this.title, this.labelButon});

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Padding(
        padding: const EdgeInsets.only(left: 20.0, right: 20, top: 20),
        child: AddUpdateWidget(labelButton: labelButon!,)
      ),
    );
  }


}
