import 'package:flutter/material.dart';
import 'package:tugas6/models/travel_model.dart';

Widget gridview() {
  Travel data = Travel();
  return GridView.builder(
    padding: EdgeInsets.all(10),
    itemCount: data.travelData.length,
    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 3,
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
    ),
    itemBuilder: (context, index) {
      final item = data.travelData[index];

      return GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) {
                return Scaffold(
                  appBar: AppBar(title: Text(item['title']!)),
                  body: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(height: 20),
                        Image.network(item['image']!, height: 250, fit: BoxFit.cover),
                        SizedBox(height: 20),
                        Text(
                          item['title']!,
                          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 15),

                        // ✅ Tambahkan deskripsi
                        Text(
                          item['desc'] ?? "Tidak ada deskripsi.",
                          style: TextStyle(fontSize: 16),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        },

        // UI item grid tetap sama
        child: Card(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: Image.network(item['image']!, fit: BoxFit.cover)),
              Text(item['title']!, textAlign: TextAlign.center),
            ],
          ),
        ),
      );
    },
  );
}
