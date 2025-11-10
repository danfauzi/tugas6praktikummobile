import 'package:flutter/material.dart';
import 'package:tugas6/models/travel_model.dart';

Widget listview(){
  Travel data = Travel();
  return ListView.builder(
    itemCount: data.travelData.length,
    itemBuilder: (context, index) {
      final item = data.travelData[index];
      return Card(
        margin: EdgeInsets.symmetric(horizontal: 5, vertical: 15),
        child: ListTile(
          leading: Image.network(
            item['image'] ?? "",
            width: 100,
            fit: BoxFit.cover,
          ),
          title: Text(
            item['title'] ?? "",
          ),

          // ✅ Klik item → pindah ke halaman detail (tanpa file baru)
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) {
                  return Scaffold(
                    appBar: AppBar(title: Text(item['title'] ?? "")),
                    body: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(height: 20),
                          Image.network(item['image'] ?? "", height: 250, fit: BoxFit.cover),
                          SizedBox(height: 20),
                          Text(
                            item['title'] ?? "",
                            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 15),
                          
                          // ✅ Tampilkan deskripsi di sini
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
        ),
      );
    },
  );
}
