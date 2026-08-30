import 'package:flutter/material.dart';

class Catalogue extends StatefulWidget {
  const Catalogue({super.key});

  @override
  State<Catalogue> createState() => _CatalogueState();
}

class _CatalogueState extends State<Catalogue>
    with SingleTickerProviderStateMixin {
  List<Map<String, List<dynamic>>> all = [
    {
      'images': [
        'https://encrypted-tbn2.gstatic.com/images?q=tbn:ANd9GcQvCYiO6tQlhWLMIHXSM7QrQavsVrio3lC3sn_WGtRmJhAT-7JQ',
        'https://encrypted-tbn1.gstatic.com/images?q=tbn:ANd9GcQtJq8Vq0x9YptfOsSrPk22DrnWEH0E9TOp-BUviyfeaPXtjDNg',
        'https://encrypted-tbn1.gstatic.com/images?q=tbn:ANd9GcSE8w_BDUi0BhmDlIq8NObmuaqDX6Cq_gzELViulYxexLJR2ziv',
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTD1HKnggsvsSqJ4nsqsAeIu-dBttUeWCtIJuYx4BAU9PnSEu0-',
        'https://encrypted-tbn3.gstatic.com/images?q=tbn:ANd9GcR4c_zt1TA29y7r3mYYAWztTzvI1DOZxZ-u6FXklWuidORjFWIK',
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcScAvoI3VrHmRXIwWXd2nsURH7V4bNgDG2dDC2aVnNvHmteRtzx',
        'https://encrypted-tbn2.gstatic.com/images?q=tbn:ANd9GcTol99vISLyhxZAOQhOItdZBlTofb8J1ZXmc0OYXVUNCVVwf7VS',
        'https://encrypted-tbn2.gstatic.com/images?q=tbn:ANd9GcQd5WaekExkRtuaYt23RGXT-EsYvW8fvCC99q0LeBX8OKVWnTj7'
      ]
    },
    {
      'maintittle': [
        'Couch Potato | Women ...',
        'Couch Potato | Men | Bl ...',
        'Mug | Explore',
        'Combo Blahst 1| Pack ...',
        'Mug | Orchard',
        'Combo Blahst 2 | Explo ..',
        'I See Combo Pack',
        'Kids Combo Blahst'
      ]
    },
    {
      'amount': [
        '₹799',
        '₹799',
        '₹399',
        '₹699',
        '₹449',
        '₹449',
        '₹1,299',
        '₹1,199'
      ]
    }
  ];
  bool ischange = false;
  late TabController _tabController;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(138, 255, 255, 255),
      appBar: AppBar(
        backgroundColor: Colors.blue,
        flexibleSpace: Center(
            child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            SizedBox(
              width: 10,
            ),
            Title(
                color: Colors.white,
                child: Text(
                  'Catalogue',
                  style: TextStyle(fontSize: 20, color: Colors.white),
                )),
            Icon(
              Icons.search,
              color: Colors.white,
            )
          ],
        )),
        bottom: TabBar(
            unselectedLabelColor: Colors.white,
            indicatorColor: Colors.white,
            labelColor: Colors.white,
            controller: _tabController,
            tabs: [
              Tab(
                text: 'Products',
              ),
              Tab(
                text: 'Categories',
              )
            ]),
      ),
      body: TabBarView(controller: _tabController, children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: ListView.builder(
            itemCount: 8,
            itemBuilder: (ctx, index) {
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(3.0),
                  child: Column(
                    // mainAxisAlignment: MainAxisAlignment.s,
                    children: [
                      Row(
                        // crossAxisAlignment: CrossAxisAlignment.start,
                        // mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              height: 70,
                              width: 70,
                              decoration: BoxDecoration(
                                  image: DecorationImage(
                                      image: NetworkImage(
                                          all[0]['images']![index]),
                                      fit: BoxFit.cover)),
                            ),
                          ),
                          SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        all[1]['maintittle']![index],
                                        style: TextStyle(
                                          fontSize: 16,
                                          // overflow: TextOverflow.ellipsis
                                        ),
                                      ),
                                    ),
                                    Icon(Icons.more_vert_outlined),
                                  ],
                                ),
                                Text('1 piece'),
                                Text(
                                  all[2]['amount']![index],
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'In stock',
                                      style:
                                          TextStyle(color: Colors.lightGreen),
                                    ),
                                    Switch(
                                        activeTrackColor: Colors.blue,
                                        focusColor: Colors.blue,
                                        value: ischange,
                                        onChanged: (valu) {
                                          setState(() {
                                            ischange = valu;
                                          });
                                        })
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(width: 350, height: 0.1, child: Divider()),
                      SizedBox(
                        width: double.infinity,
                        child: TextButton.icon(
                          style: ButtonStyle(
                              shape: WidgetStatePropertyAll(
                                  RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10))),
                              iconColor: WidgetStatePropertyAll(Colors.blue)),
                          onPressed: () {},
                          icon: Icon(Icons.share),
                          label: Text('Share Product'),
                        ),
                      )
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        Center(
            child: Text(
          'hello'.toUpperCase(),
          style: TextStyle(color: Colors.white, fontSize: 50),
        )),
      ]),
    );
  }
}
