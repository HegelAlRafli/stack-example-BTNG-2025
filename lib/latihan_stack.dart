import 'package:flutter/material.dart';

class LatihanStackPage extends StatefulWidget {
  const LatihanStackPage({super.key});

  @override
  State<LatihanStackPage> createState() => _LatihanStackPageState();
}

class _LatihanStackPageState extends State<LatihanStackPage> {
  final List<String> indomieSteps = [
    "Didihkan air secukupnya dalam panci, biasanya sekitar 400–500 ml untuk satu bungkus mi instan.",
    "Masukkan mi ke dalam air mendidih dan rebus selama 3–4 menit hingga teksturnya menjadi empuk dan matang merata.",
    "Sambil menunggu mi matang, buka bungkus bumbu, kecap, dan minyak, lalu tuang semuanya ke dalam mangkuk saji.",
    "Setelah mi matang, tiriskan airnya sesuai selera—bisa disisakan sedikit untuk mi kuah atau ditiriskan habis untuk mi goreng.",
    "Masukkan mi panas ke dalam mangkuk berisi bumbu, kemudian aduk rata hingga semua bumbu tercampur sempurna dan mi berkilau.",
    "Tambahkan pelengkap seperti telur rebus, sayuran, bakso, atau topping favorit lainnya untuk cita rasa lebih nikmat.",
    "Sajikan mi Indomie selagi hangat agar rasa gurih dan bumbunya terasa maksimal.",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF0F0F0),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      height: 500,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Color(0xFFF06D37),
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(30),
                          bottomRight: Radius.circular(30),
                        ),
                      ),
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 30),
                          height: 180,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Indomie",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                "Indomie adalah merek mi instan asal Indonesia yang terkenal dengan cita rasa gurih dan bumbunya yang khas. Tersedia dalam berbagai varian rasa, Indomie digemari masyarakat Indonesia dan dunia.",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: -25,
                      right: 0,
                      left: 0,
                      child: Center(
                        child: Container(
                          height: 50,
                          width: 200,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Center(
                            child: Text(
                              "TO - DO",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(30),
                        bottomRight: Radius.circular(30),
                      ),
                      child: Image.asset(
                        "assets/pad-thai.png",
                        height: 320,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      bottom: -25,
                      left: 0,
                      right: 0,
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 30),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              width: 125,
                              height: 50,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "4.5/5",
                                    style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  SizedBox(width: 8),
                                  Icon(
                                    Icons.star,
                                    color: Colors.amber,
                                    size: 18,
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              width: 50,
                              height: 50,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Icon(Icons.favorite, color: Colors.pink),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Container(
              margin: EdgeInsets.only(top: 60, bottom: 30),
              padding: EdgeInsets.symmetric(horizontal: 30),
              child: ListView.builder(
                shrinkWrap: true,

                itemCount: indomieSteps.length,
                itemBuilder: (context, index) {
                  return Container(
                    margin: EdgeInsets.only(bottom: 16),
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Text("${index + 1}", style: TextStyle(fontSize: 20)),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            indomieSteps[index],
                            style: TextStyle(fontSize: 10),
                          ),
                        ),
                        SizedBox(width: 10),
                        Icon(Icons.check_box, color: Colors.green),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
