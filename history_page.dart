import 'package:flutter/material.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> history = [
      {
        "name": "Game 1",
        "status": "Selesai",
        "checked": true,
      },
      {
        "name": "Game 2",
        "status": "Dipinjam",
        "checked": true,
      },
      {
        "name": "Game 3",
        "status": "Selesai",
        "checked": true,
      },
    ];

    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: Center(
        child: Container(
          width: 360,
          height: 760,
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
                const SizedBox(height: 50),

                // BOX RIWAYAT
                Container(
                  width: 270,
                  height: 430,
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.black,
                      width: 2,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Riwayat Penyewaan",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight:
                              FontWeight.w500,
                        ),
                      ),

                      const SizedBox(height: 50),

                      ...history.map(
                        (item) => Padding(
                          padding:
                              const EdgeInsets.only(
                            bottom: 16,
                          ),
                          child: Row(
                            children: [
                              Icon(
                                item["checked"]
                                    ? Icons.check_circle
                                    : Icons.circle_outlined,
                                size: 18,
                              ),

                              const SizedBox(
                                  width: 8),

                              Expanded(
                                child: Text(
                                  "${item["name"]} - ${item["status"]}",
                                  style:
                                      const TextStyle(
                                    fontSize: 18,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 40),

                // BUTTON KEMBALI
                SizedBox(
                  width: 140,
                  height: 40,
                  child: ElevatedButton(
                    style:
                        ElevatedButton.styleFrom(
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
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}