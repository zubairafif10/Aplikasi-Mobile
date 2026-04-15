import 'package:flutter/material.dart';
import 'detail_page.dart';
import 'history_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController searchController =
      TextEditingController();

  final List<String> games = [
    "Game 1",
    "Game 2",
    "Game 3",
  ];

  void searchGame(String value) {
    String keyword = value.trim().toLowerCase();

    for (String game in games) {
      if (game.toLowerCase() == keyword) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailPage(
              gameName: game,
              price: "Rp 10.000",
              duration: "1 Hari",
            ),
          ),
        );
        return;
      }
    }

    // jika game tidak ditemukan
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Game tidak ditemukan"),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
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
                const SizedBox(height: 40),

                // SEARCH BAR
                Container(
                  width: 250,
                  height: 38,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: TextField(
                    controller: searchController,
                    onSubmitted: (value) {
                      searchGame(value);
                    },
                    decoration: const InputDecoration(
                      hintText: "search game",
                      prefixIcon: Icon(
                        Icons.search,
                        size: 18,
                      ),
                      border: InputBorder.none,
                      contentPadding:
                          EdgeInsets.symmetric(
                        vertical: 8,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 50),

                // BOX GAME POPULER
                Container(
                  width: 270,
                  height: 360,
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
                        "Game Populer",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      const SizedBox(height: 40),

                      ...games.map(
                        (game) => Padding(
                          padding:
                              const EdgeInsets.only(
                            bottom: 18,
                          ),
                          child: Row(
                            mainAxisAlignment:
                                MainAxisAlignment
                                    .spaceBetween,
                            children: [
                              Text(
                                game,
                                style:
                                    const TextStyle(
                                  fontSize: 16,
                                ),
                              ),

                              // BUTTON SEWA
                              SizedBox(
                                width: 75,
                                height: 35,
                                child: ElevatedButton(
                                  style:
                                      ElevatedButton
                                          .styleFrom(
                                    backgroundColor:
                                        Colors.white,
                                    foregroundColor:
                                        Colors.black,
                                    side:
                                        const BorderSide(
                                      color: Colors.black,
                                    ),
                                    padding:
                                        EdgeInsets.zero,
                                  ),
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder:
                                            (context) =>
                                                DetailPage(
                                          gameName:
                                              game,
                                          price:
                                              "Rp 10.000",
                                          duration:
                                              "1 Hari",
                                        ),
                                      ),
                                    );
                                  },
                                  child: const Text(
                                    "Sewa",
                                    maxLines: 1,
                                    style:
                                        TextStyle(
                                      fontSize:
                                          12,
                                    ),
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 35),

                // BUTTON BAWAH
                Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceEvenly,
                  children: [
                    SizedBox(
                      width: 90,
                      height: 38,
                      child: ElevatedButton(
                        style: ElevatedButton
                            .styleFrom(
                          backgroundColor:
                              Colors.white,
                          foregroundColor:
                              Colors.black,
                          side: const BorderSide(
                            color: Colors.black,
                          ),
                        ),
                        onPressed: () {},
                        child:
                            const Text("Home"),
                      ),
                    ),

                    SizedBox(
                      width: 100,
                      height: 38,
                      child: ElevatedButton(
                        style: ElevatedButton
                            .styleFrom(
                          backgroundColor:
                              Colors.white,
                          foregroundColor:
                              Colors.black,
                          side: const BorderSide(
                            color: Colors.black,
                          ),
                          padding:
                              EdgeInsets.zero,
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:
                                  (context) =>
                                      const HistoryPage(),
                            ),
                          );
                        },
                        child: const Text(
                          "Riwayat",
                          maxLines: 1,
                          style: TextStyle(
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}