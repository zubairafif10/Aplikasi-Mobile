import 'package:flutter/material.dart';
import 'history_page.dart';

class DetailPage extends StatelessWidget {
  final String gameName;
  final String price;
  final String duration;

  const DetailPage({
    super.key,
    required this.gameName,
    required this.price,
    required this.duration,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],

      // APP BAR TOMBOL KEMBALI
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: const Text(
          "Detail Game",
          style: TextStyle(color: Colors.black),
        ),
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.black,
          ),
          onPressed: () {
            Navigator.pop(context); // kembali ke home
          },
        ),
      ),

      body: SingleChildScrollView(
        child: Center(
        child: Container(
          width: 340,
          height: 620,
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(
              color: Colors.black,
              width: 4,
            ),
            borderRadius: BorderRadius.circular(25),
          ),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              children: [
                const SizedBox(height: 40),

                // KOTAK DETAIL GAME
                Container(
                  width: 270,
                  height: 520,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.black,
                      width: 2,
                    ),
                  ),
                  child: Column(
                    children: [
                      const SizedBox(height: 15),

                      // ICON GAME
                      const Icon(
                        Icons.videogame_asset,
                        size: 90,
                      ),

                      const SizedBox(height: 50),

                      // DETAIL TEXT
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            Text(
                              gameName,
                              style: const TextStyle(
                                fontSize: 22,
                              ),
                            ),

                            const SizedBox(height: 12),

                            Text(
                              "Harga   : $price",
                              style: const TextStyle(
                                fontSize: 20,
                              ),
                            ),

                            Text(
                              "Durasi  : $duration",
                              style: const TextStyle(
                                fontSize: 20,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const Spacer(),

                      // BUTTON SEWA SEKARANG
                      SizedBox(
                        width: 160,
                        height: 42,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                Colors.white,
                            foregroundColor:
                                Colors.black,
                            side: const BorderSide(
                              color: Colors.black,
                            ),
                          ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const HistoryPage(),
                              ),
                            );
                          },
                          child: const Text(
                            "Sewa Sekarang",
                            maxLines: 1,
                            style: TextStyle(
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 15),

                      // BUTTON KEMBALI
                      SizedBox(
                        width: 160,
                        height: 42,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                Colors.white,
                            foregroundColor:
                                Colors.black,
                            side: const BorderSide(
                              color: Colors.black,
                            ),
                          ),
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: const Text(
                            "Kembali",
                            maxLines: 1,
                            style: TextStyle(
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );    
  }@override
  StatelessElement createElement() {
    // throw UnimplementedError();
    return super.createElement();
  }
}