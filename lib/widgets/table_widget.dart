// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class TableWidget extends StatefulWidget {
  List<Map<String, dynamic>> item;
  TableWidget({super.key, required this.item});

  @override
  State<TableWidget> createState() => _TableWidgetState();
}

class _TableWidgetState extends State<TableWidget> {
  @override
  Widget build(BuildContext context) {
    return DataTable(
      horizontalMargin: 12,
      columnSpacing: 20,
      dataRowHeight: 120,
      headingRowHeight: 40,
      border: TableBorder.all(color: Colors.grey),
      columns: [
        DataColumn(
          label: SizedBox(
            width: 50,
            child: Center(
              child: Text(
                'ID',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ),
        DataColumn(
          label: SizedBox(
            width: 150,
            child: Center(
              child: Text(
                'Image',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ),
        DataColumn(
          label: SizedBox(
            width: 100,
            child: Center(
              child: Text(
                'Category',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ),
        DataColumn(
          label: SizedBox(
            width: 150,
            child: Center(
              child: Text(
                'Title',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ),
        DataColumn(
          label: SizedBox(
            width: 80,
            child: Center(
              child: Text(
                'Price',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ),
      ],
      rows: widget.item.map((item) {
        return DataRow(
          cells: [
            DataCell(
              SizedBox(
                width: 50,
                child: Center(child: Text(item['id'].toString())),
              ),
            ),
            DataCell(
              SizedBox(
                width: 150,
                child: Image.network(
                  item['image'].toString(),
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Center(
                      child: CircularProgressIndicator(
                        value: loadingProgress.expectedTotalBytes != null
                            ? loadingProgress.cumulativeBytesLoaded /
                                  loadingProgress.expectedTotalBytes!
                            : null,
                      ),
                    );
                  },
                  errorBuilder: (context, error, stackTrace) =>
                      Center(child: Icon(Icons.broken_image)),
                  height: 120,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            DataCell(
              SizedBox(
                width: 100,
                child: Center(child: Text(item['category'].toString())),
              ),
            ),
            DataCell(
              SizedBox(
                width: 150,
                child: Center(child: Text(item['title'].toString())),
              ),
            ),
            DataCell(
              SizedBox(
                width: 80,
                child: Center(child: Text('${item['price'].toString()} \$')),
              ),
            ),
          ],
        );
      }).toList(),
    );
  }
}
