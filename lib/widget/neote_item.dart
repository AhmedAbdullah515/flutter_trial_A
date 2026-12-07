import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_triala/model/notes_model.dart';
// import 'package:flutter_application_trial_a/model/notes_model.dart';

class NeoteItem extends StatelessWidget {
  Note item;
  //  final VoidCallback onAdd;
  final VoidCallback onDelete;

  NeoteItem({super.key, required this.item, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: .circular(20)),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: .stretch,
          children: [
            Text(
              item.title,
              style: TextStyle(
                color: Colors.black,
                fontWeight: .bold,
                fontSize: 22,
              ),
            ),
            SizedBox(height: 10),
            Text(
              item.des,
              style: TextStyle(color: Colors.grey.shade700),
              maxLines: 3,
            ),
            SizedBox(height: 10),
            Row(
              crossAxisAlignment: .start,
              mainAxisAlignment: .start,
              mainAxisSize: .min,
              children: [
                Icon(Icons.event),
                SizedBox(width: 2),
                Text(item.date, style: TextStyle(color: Colors.black)),
                SizedBox(width: 10),
                IconButton(
                  onPressed: onDelete,
                  icon: Icon(Icons.delete, color: Colors.red),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
