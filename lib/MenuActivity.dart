import 'package:flutter/material.dart';

class Menuactivity extends StatelessWidget {
  final List<Map<String, dynamic>> items =[
    {
      "kode_produk":"PRD-001",
      "deskripsi":"Good Day Freeze",
      "harga":15000,
      "stok":5,
      "rating":4.8,
      "gambar":"gambar/001.jpg"
    },
    {
      "kode_produk":"PRD-002",
      "deskripsi":"Kapal Api",
      "harga":20000,
      "stok":6,
      "rating":4.7,
      "gambar":"gambar/002.jpg"
    },
    {
      "kode_produk":"PRD-003",
      "deskripsi":"Torabika Coffee",
      "harga":21000,
      "stok":5,
      "rating":4.8,
      "gambar":"gambar/003.jpg"
    },
    {
      "kode_produk":"PRD-004",
      "deskripsi":"Pikopi ",
      "harga":13000,
      "stok":5,
      "rating":4.4,
      "gambar":"gambar/004.jpg"
    },
  
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body:
      Padding(padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
        Container(
          decoration: BoxDecoration(
            color:Colors.grey,
            borderRadius: BorderRadius.only(topRight: Radius.circular(20),
            bottomRight: Radius.circular(20))
          ),
          child: Row(
            children: [
              Image.asset('gambar/Logo.png'),
            Text('LKS MART', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30,color:Colors.blueAccent ),
              ),
             
            ],
          ),
         
        ),

           const SizedBox(height: 10),
           Row(
            children: [
               Text('LKS MART', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15,color:Colors.blueAccent )),
               const SizedBox(width: 40,),
               Container(
                width: 50,
                height: 100,
                decoration: BoxDecoration(
                  color:Colors.grey,
                  
                  borderRadius: BorderRadius.all(Radius.circular(20))
                ),
                child: Row(
                  children: [
                    Text('Cari disini 😔', style: TextStyle(fontSize: 10),),
                    const SizedBox(width: 50,),
                    Icon(Icons.search),

                  ],
                ),
               )
            ],
           ),
           Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color:const Color.fromARGB(255, 212, 212, 212),
            borderRadius: BorderRadius.all(Radius.circular(20)),
            ),
            child: Column(
              children: [
      //           ListView.builder(
      //   itemCount: items.length,
      //   itemBuilder: (context, index){
      //       final item = items[index];
      //       return Card(
      //         margin: EdgeInsets.all(10),
      //         child: ListTile(
      //           leading: Image.asset(
      //           item['gambar'],
      //           width: 50,
      //           height: 50,
      //           fit: BoxFit.cover,
      //         ),
      //         title: Text(item['deskripsi']),
      //         subtitle: Text(
      //             "Kode:Rp${item['deskripsi']}\nRp${item['harga']}\n"),
      //         ),
      //       );
      //   }
      
      // ) ,
              ],
            ),
           )
        ],
      ),
      )
      
    );
  }
}