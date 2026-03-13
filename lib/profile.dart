import 'package:flutter/material.dart';

class Editprofile extends StatefulWidget {
  const Editprofile({super.key});

  @override
  State<Editprofile> createState() => _EditprofileState();
}

class _EditprofileState extends State<Editprofile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('Profile Page'),
        ),
        body: Container(
            padding: EdgeInsets.only(left: 15, top: 20, right: 15),
            child: Column(
              children: [
                SizedBox(
                  width: 120,
                  height: 120,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(100),
                    child: Image(image: AssetImage('assets/images/user.png')),
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                SizedBox(
                  width: 200,
                  child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          side: BorderSide.none,
                          shape: StadiumBorder()),
                      child: Text(
                        'edit profile',
                        style: TextStyle(color: Colors.white),
                      )),
                ),
                SizedBox(
                  height: 30,
                ),
                Divider(),
                SizedBox(
                  height: 10,
                ),
                ListTile(
                  leading: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        color: const Color.fromARGB(255, 127, 151, 163)),
                    child: Icon(
                      Icons.settings,
                      color: Colors.black,
                    ),
                  ),
                  title: Text(
                    "Settings",
                  ),
                  trailing:Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                    
                        color:Colors.grey
                        ),
                    child: Icon(
                      Icons.settings,
                      color: Colors.grey,
                    ), 
                ),
                )
              ]
            )
            
            ),
            
            );
  }
}

// Widget buildTextField( 
//     String labelText, String placeholader, bool isPasswordTextField) { 
//   return Padding( 
//     padding: EdgeInsets.only(bottom: 30),
//     child: TextField(

//     ),
//   );
// }
