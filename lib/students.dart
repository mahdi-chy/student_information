import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class Students extends StatelessWidget {
  Students({super.key});

  final CollectionReference students = FirebaseFirestore.instance.collection("students");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Student List"),
        backgroundColor: Colors.deepPurpleAccent,
        foregroundColor: Colors.white,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: students.orderBy("rollNumber").snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          final docs = snapshot.data!.docs;
          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final student = docs[index];
              return Card(
                margin: EdgeInsets.all(10),
                elevation: 5,
                child: ListTile(
                  leading: Image.network(student["image"], height: 100, width: 60),
                  title: Text("Name: ${student["name"]}"),
                  subtitle: Text(
                    " Course Name: ${student["course"]} \n Roll Number: ${student["rollNumber"]}",
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
