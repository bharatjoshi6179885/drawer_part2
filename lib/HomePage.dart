import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'drawer_pages/drawer_home_page.dart';

class HomePage extends StatefulWidget {

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedDrawerIndex = 0;

  List<Map<String, dynamic>> drawerItems = [
    {
      "icon" : Icon(Icons.home),
      "title" : "Home",
      "page" : DrawerHomePage()
    },
    {
      "icon" : Icon(Icons.account_circle_outlined),
      "title" : "My Profile",
      "page" : Container(
        color: Colors.orange.shade100,
        child: Center(
          child: Text("My Profile"),
        ),
      )
    },
    {
      "icon" : Icon(Icons.settings_outlined),
      "title" : "Settings",
      "page" : Container(
        color: Colors.grey.shade100,
        child: Center(
          child: Text("Settings"),
        ),
      )
    },
    {
      "icon" : Icon(Icons.logout),
      "title" : "Logout",
      "page" : Container()
    }

    ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title: Text("Home"),
      ),
      drawer: Drawer(
        width: 300,
        elevation: 11,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 40.0, horizontal: 5),
          child: Column(
            children: [
              headerLay(),
              Flexible(child: ListView.builder(
                itemCount: drawerItems.length,
                  itemBuilder:(_, index){
                  var currItem = drawerItems[index];
                  return ListTile(
                    onTap: (){
                      selectedDrawerIndex = index;
                      setState(() {});
                      Navigator.pop(context);

                    },
                    iconColor: Colors.white,
                    textColor: Colors.white,
                    leading:currItem['icon'],
                    title: Text('${currItem['title']}')
                  );
                  }
              ))



            ],
          ),
        ),
        backgroundColor: Colors.blue.shade200,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.horizontal(right: Radius.circular(21))

        ),

      ),
      body: drawerItems[selectedDrawerIndex]["page"],

    );
  }

  Widget headerLay(){
    return ListTile(
      textColor: Colors.white,
      leading:SizedBox(
        width: 80,
        height: 80,
        child: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white,
                width: 2
              ),
              image: DecorationImage(
                fit: BoxFit.cover,
              image: NetworkImage("https://img.freepik.com/premium-photo/happy-man-ai-generated-portrait-user-profile_1119669-1.jpg?w=2000")
          )
          ),
        ),
      ),
      title: Text("Tom"),
      subtitle: Text("bj8650899@gmail.com"),
    );
  }
}
