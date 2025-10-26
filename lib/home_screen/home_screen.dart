import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.arrow_back),
        backgroundColor: Colors.white,
        centerTitle: true,
        title: Text(
          "My Profile",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w900,
            fontSize: 22,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: Icon(Icons.settings_outlined),
          ),
        ],
      ),
      body: Column(
        spacing: 20,
        children: [
          Container(
            height: 200,
            width: MediaQuery.sizeOf(context).width,
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: Colors.grey,
                  offset: Offset(0, 10),
                  blurRadius: 10,
                ),
              ],
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xffFFFFFFFF), Colors.indigoAccent],
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(25.0),
              child: Row(
                spacing: 15,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Stack(
                    children: [
                      CircleAvatar(
                        radius: 64,
                        backgroundImage: AssetImage("assets/image/profile.jpg"),
                      ),
                      Positioned(
                        right: 5,
                        bottom: 5,
                        child: CircleAvatar(
                          backgroundColor: Colors.white,
                          radius: 18,
                          child: Center(
                            child: Icon(
                              Icons.photo_camera_outlined,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Charlotte King",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 27,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      Text(
                        "@jognkinggraphics",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 10),
                      Container(
                        height: 40,
                        width: 130,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: Colors.redAccent,
                        ),
                        child: Center(
                          child: Text(
                            "Edit profile",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Column(
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  //color: Colors.indigo[50],
                ),
                child: Column(
                  spacing: 10,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ListView(
                        shrinkWrap: true,
                        children: [
                          _buildCard(
                            title: 'Favorite',
                            trIcon: Icons.favorite_outline,
                          ),
                          _buildCard(
                            title: 'Downloads',
                            trIcon: Icons.sim_card_download_outlined,
                          ),
                          Divider(),
                          _buildCard(
                            title: 'Language',
                            trIcon: Icons.language_outlined,
                          ),
                          _buildCard(
                            title: 'Location',
                            trIcon: Icons.location_on_outlined,
                          ),
                          _buildCard(
                            title: 'Subscription',
                            trIcon: Icons.subscriptions_outlined,
                          ),
                          Divider(),
                          _buildCard(
                            title: 'Clear cache',
                            trIcon: Icons.delete_outline,
                          ),
                          _buildCard(
                            title: 'Clear history',
                            trIcon: Icons.history_outlined,
                          ),
                          SizedBox(height: 10),
                          _buildCard(
                            title: 'Log out',
                            trIcon: Icons.logout,
                            iconColor: Colors.red,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Container _buildCard({
    required String title,
    required IconData trIcon,
    Color? iconColor,
  }) {
    return Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
      child: ListTile(
        leading: Icon(trIcon, size: 25, color: iconColor ?? Colors.black),
        title: Text(
          "${title}",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
        trailing: Icon(Icons.arrow_forward_ios),
      ),
    );
  }
}
