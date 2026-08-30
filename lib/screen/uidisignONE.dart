import 'package:flutter/material.dart';

// ignore: must_be_immutable
class Uidisignone extends StatefulWidget {
  Uidisignone({super.key});
  int _selectedIndex = 0;

  @override
  State<Uidisignone> createState() => _UidisignoneState();
}

class _UidisignoneState extends State<Uidisignone> {
  List<String> texts = [
    'Share Dukaan App',
    'Change Language',
    'WhatsApp Chat Support',
    'Privacy Policy',
    'Rate Us',
    "Sign Out"
  ];

  List<dynamic> iconslist = [
    Icons.share,
    Icons.message,
    Icons.messenger,
    Icons.lock,
    Icons.star,
    Icons.logout
  ];

  bool isswitchon = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.blue,
        // leading: Icon(
        //   Icons.arrow_back,
        //   size: 38,
        //   color: Colors.white,
        // ),
        flexibleSpace: Column(
          children: [
            SizedBox(
              height: 30,
            ),
            Row(
              children: [
                const SizedBox(
                  width: 10,
                ),
                IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(
                      Icons.arrow_back,
                      color: Colors.white,
                    )),
                const SizedBox(
                  width: 40,
                ),
                const Text(
                  'Additional Information',
                  style: TextStyle(color: Colors.white, fontSize: 22),
                ),
              ],
            ),
          ],
        ),
      ),
      body: ListView.builder(
          itemBuilder: (ctx, index) {
            return ListTile(
              leading: Icon(iconslist[index]),
              title: Text(texts[index]),
              trailing: index == 2
                  ? Switch(
                      activeColor: Colors.blue,
                      value: isswitchon,
                      onChanged: (value) {
                        setState(() {
                          isswitchon = value;
                        });
                      })
                  : index == 0 || index == 1
                      ? Icon(Icons.chevron_right)
                      : null,
            );
          },
          itemCount: texts.length),
    );
  }
}
