import 'package:flutter/material.dart';

class Dukaanpremium extends StatefulWidget {
  Dukaanpremium({super.key});

  @override
  State<Dukaanpremium> createState() => _DukaanpremiumState();
}

class _DukaanpremiumState extends State<Dukaanpremium> {
  List<Map<String, List<dynamic>>> all = [
    {
      'images': [
        'https://encrypted-tbn1.gstatic.com/images?q=tbn:ANd9GcTkKNzUaeRFFdMd3UnvOl3_nqnV7odxsLvIy8lOKBG49yA4pLRH',
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQqrxkFZ5y8AtK5536Qdk23nhgtobllf8JgYLbqSai0R1zuHJbx',
        'https://encrypted-tbn2.gstatic.com/images?q=tbn:ANd9GcTbklT1qIeenrPCLoZ85GUncOFtcWVbKM0X2MUE9Xa9-UhI9LQa',
        'https://encrypted-tbn2.gstatic.com/images?q=tbn:ANd9GcSUymCBJhtG0sAYBC1sqbykOxO4c3Wj7ylGDW27PIqxldVbEpsx'
      ]
    },
    {
      'tittle': [
        'Custom domain name',
        'Verified seller badge',
        'Dukaan for PC',
        'Priority support'
      ]
    },
    {
      'firsTtext': [
        'Get your own custom domain and build',
        'Get green verified badge under your',
        'Access all the exclusive premium',
        'Get your questions resolved with our'
      ]
    },
    {
      'secondtext': [
        'your brand on the internet.',
        'store name and build trust.',
        'features on Dukaan for PC.',
        'priority customer support'
      ]
    },
    {
      'thirdtext': [
        '',
        '',
        'Dukaan caters to a wide variety of sellers. Be it a',
        'small grocery store or a big legacy brand - anyone',
        'who wants to sell their products\nservices online',
        'Dukaan is the perfect platform for you.'
      ]
    },
    {
      'fourthtext': [
        'What is your refund policy?',
        'Will there be an automatic charge after the\npaid trial?',
        'What payment methods do you offer?',
        'What happens when my free trial ends?',
        'What are the terms for the custom domain?'
      ]
    }
  ];
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: const Color.fromARGB(255, 255, 255, 255),
        body: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(
                    height: 250,
                  ),
                  Container(
                    width: double.infinity,
                    child: Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Features',
                            style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.black),
                          ),
                          ListView.builder(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemBuilder: (ctx, index) {
                              return Padding(
                                padding: const EdgeInsets.all(15.0),
                                child: Row(
                                  children: [
                                    Container(
                                      height: 50,
                                      width: 50,
                                      decoration: BoxDecoration(
                                          image: DecorationImage(
                                              image: NetworkImage(
                                                  all[0]['images']![index]))),
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          all[1]['tittle']![index],
                                          style: TextStyle(
                                            fontSize: 17,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Text(all[2]['firsTtext']![index]),
                                        Text(all[3]['secondtext']![index])
                                      ],
                                    )
                                  ],
                                ),
                              );
                            },
                            itemCount: 4,
                          )
                        ],
                      ),
                    ),
                  ),
                  Divider(),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: double.infinity,
                        child: Row(
                          children: [
                            SizedBox(
                              width: 30,
                            ),
                            Text(
                              'What is Dukaan Premium?',
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            child: GestureDetector(
                              onTap: () async {
                                // final url = 'https://www.example.com';
                                // // Check if the URL can be launched
                                // if (await canLaunch(url)) {
                                //   // Launch the URL
                                //   await launch(url);
                                // } else {
                                //   throw 'Could not launch $url';
                                // }
                              },
                            ),
                            alignment: Alignment.center,
                            height: 200,
                            width: 350,
                            decoration: BoxDecoration(
                                image: DecorationImage(
                                    image: AssetImage(
                                        'assets/Screenshot 2024-10-30 200254.png'),
                                    fit: BoxFit.fill)),
                          ),
                        ],
                      )
                    ],
                  ),
                  Divider(),
                  Container(
                    alignment: Alignment.center,
                    height: 200,
                    child: ListView.builder(
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (ctx, index) {
                        return index == 0
                            ? Row(
                                children: [
                                  SizedBox(
                                    width: 30,
                                  ),
                                  Text(
                                    'Frequently asked questions',
                                    style: TextStyle(
                                        fontSize: 17,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ],
                              )
                            : index == 1
                                ? Row(
                                    children: [
                                      SizedBox(
                                        width: 30,
                                      ),
                                      Text(
                                          'What types of businesses can use Dukaan\nPremium?',
                                          style: TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.bold)),
                                    ],
                                  )
                                : Row(
                                    children: [
                                      SizedBox(
                                        width: 30,
                                      ),
                                      Text(all[4]['thirdtext']![index]),
                                    ],
                                  );
                      },
                      itemCount: 6,
                    ),
                  ),
                  Divider(),
                  Container(
                    height: 300,
                    width: 350,
                    child: ListView.separated(
                        physics: NeverScrollableScrollPhysics(),
                        itemBuilder: (ctx, index) {
                          return SizedBox(
                            height: 50,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                    child: Text(all[5]['fourthtext']![index],
                                        style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w500))),
                                Icon(Icons.plus_one)
                              ],
                            ),
                          );
                        },
                        separatorBuilder: (ctx, index) {
                          return Divider(
                            color: Colors.grey.shade300,
                            thickness: 1,
                            height: 1,
                          );
                        },
                        itemCount: 5),
                  ),
                  Divider(),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(15.0),
                        child: Row(
                          children: [
                            SizedBox(
                              width: 10,
                            ),
                            Text('Need help? Get in touch',
                                style: TextStyle(
                                    fontSize: 18, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          SizedBox(
                            height: 60,
                            width: 150,
                            child: TextButton.icon(
                                style: ButtonStyle(
                                    shape: WidgetStatePropertyAll(
                                        RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(10))),
                                    side: WidgetStatePropertyAll(BorderSide(
                                      color: Colors.black,
                                      width: 1,
                                    ))),
                                onPressed: () {},
                                label: Column(
                                  children: [
                                    Icon(
                                      Icons.message,
                                      color: Colors.black,
                                    ),
                                    Text('Live Chat',
                                        style: TextStyle(color: Colors.black)),
                                  ],
                                )),
                          ),
                          SizedBox(
                            height: 60,
                            width: 150,
                            child: TextButton.icon(
                                style: ButtonStyle(
                                    shape: WidgetStatePropertyAll(
                                        RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(10))),
                                    side: WidgetStatePropertyAll(BorderSide(
                                      color: Colors.black,
                                      width: 1,
                                    ))),
                                onPressed: () {},
                                label: Column(
                                  children: [
                                    Icon(Icons.call, color: Colors.black),
                                    Text(
                                      'Phone Call',
                                      style: TextStyle(color: Colors.black),
                                    ),
                                  ],
                                )),
                          )
                        ],
                      )
                    ],
                  ),
                  Divider(),
                  Container(
                    width: 380,
                    height: 50,
                    child: TabBar(
                        labelColor: Colors.white,
                        unselectedLabelColor: Colors.blue,
                        indicatorSize: TabBarIndicatorSize.tab,
                        indicatorColor: Colors.blue,
                        indicator: BoxDecoration(
                            color: Colors.blue,
                            borderRadius: BorderRadius.circular(10)),
                        tabs: [
                          Container(
                            child: Tab(
                              text: 'Select domain',
                            ),
                          ),
                          Tab(
                            text: 'Get Premium',
                          )
                        ]),
                  )
                ],
              ),
            ),
            Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Container(
                  height: 90,
                  child: AppBar(
                    automaticallyImplyLeading: false,
                    backgroundColor: Colors.blue,
                    flexibleSpace: Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: Row(
                        children: [
                          IconButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              icon: Icon(
                                Icons.arrow_back,
                                color: Colors.white,
                              )),
                          SizedBox(
                            width: 50,
                          ),
                          Text(
                            'Dukaan premium',
                            style: TextStyle(fontSize: 23, color: Colors.white),
                          )
                        ],
                      ),
                    ),
                  ),
                )),
            Positioned(
                top: 70,
                left: 10,
                right: 10,
                child: SingleChildScrollView(
                  child: Container(
                    height: 180,
                    child: Column(
                      children: [
                        Container(
                          height: 60,
                          width: 120,
                          decoration: BoxDecoration(
                              image: DecorationImage(
                                  image: NetworkImage(
                                      'https://encrypted-tbn1.gstatic.com/images?q=tbn:ANd9GcSUFPZr0BzxrSeGvbikSWjbHj35evji2C8PPi1qRF6A6MRSD93r'),
                                  fit: BoxFit.cover)),
                        ),
                        Text(
                          'Get Dukaan Premium for just',
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        Text('₹4,999/year',
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold)),
                        Text('All the advanced features for scaling your'),
                        Text('business.')
                      ],
                    ),
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.black,
                              blurRadius: 10,
                              offset: Offset(0, 3),
                              spreadRadius: 2)
                        ]),
                  ),
                ))
          ],
        ),
      ),
    );
  }
}
