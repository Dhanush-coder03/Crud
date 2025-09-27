import 'package:flutter/material.dart';
import 'package:google_sigin/themep.dart';
import 'package:provider/provider.dart';

class Notes extends StatefulWidget {
  const Notes({super.key});

  @override
  State<Notes> createState() => _NotesState();
}

class _NotesState extends State<Notes> {
  final FocusNode phone = FocusNode();



  TextEditingController nameController = TextEditingController();
  TextEditingController mailController = TextEditingController();
  TextEditingController passController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  TextEditingController editController = TextEditingController();

  List<AddItem> items = [];

  void addItem() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Enter Details"),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextFormField(
                controller: nameController,
                decoration: InputDecoration(labelText: "Name"),
              ),
              TextFormField(
                controller: mailController,
                decoration: InputDecoration(labelText: "Email"),
              ),
              TextFormField(
                controller: passController,
                decoration: InputDecoration(labelText: "Password"),
              ),
              TextFormField(
                controller: mobileController,
                decoration: InputDecoration(labelText: "Mobile"),
              ),
            ],
          ),
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              setState(() {
                items.add(
                  AddItem(
                    name: nameController.text,
                    mail: mailController.text,
                    pass: passController.text,
                    mobile: mobileController.text,
                  ),
                );
              });
              Navigator.pop(context);
            },
            child: Text("Add"),
          ),
        ],
      ),
    );
  }
  void showitem(int index) {
    nameController.text = items[index].name;
    mailController.text = items[index].mail;
    passController.text = items[index].pass;
    mobileController.text = items[index].pass;

    showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: Text("Edit The Details"),
          content: Column(
            children: [
              TextFormField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: "Name",
                ),

              ),
              TextFormField(
                controller: passController,
                decoration: InputDecoration(
                  labelText: "Password",
                ),
              ),
              TextFormField(
                controller: mailController,
                decoration: InputDecoration(
                  labelText: "Mail",
                ),
              ),
              TextFormField(
                controller: mobileController,
                decoration: InputDecoration(
                  labelText: "Mobile Number",
                ),
              ),
              ElevatedButton(onPressed: (){
                setState(() {
                  items[index]=(AddItem
                    (
                      name: nameController.text,
                      pass: passController.text,
                      mail: mailController.text,
                      mobile: mobileController.text
                  )
                  );
                });
                Navigator.pop(context);
              }, child: Text("Update"))
            ],
          ),
        )
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomRight: Radius.circular(10),
            bottomLeft: Radius.circular(10),
          ),
        ),
        title: Text("Notes"),
        actions: [
          IconButton(
            icon: Icon(
              Provider.of<ThemeProvider>(context).isDarkMode
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),
            onPressed: () {
              Provider.of<ThemeProvider>(context, listen: false).toggleTheme();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: items.length,
              itemBuilder: (_, index) {
                final item = items[index];
                return Card(
                  margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: ListTile(
                    title: Text(item.name),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Email: ${item.mail}"),
                        Text("Password: ${item.pass}"),
                        Text("Mobile: ${item.mobile}"),
                      ],
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(onPressed: () {
                          setState(() {
                            showitem(index);
                          });
                        }, icon: Icon(Icons.edit)),
                        IconButton(onPressed: () {
                          setState(() {
                            items.removeAt(index);
                          });
                        }, icon: Icon(Icons.delete))
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: addItem,
        child: Icon(Icons.add),
      ),
    );
  }
}

class AddItem {
  String name;
  String pass;
  String mail;
  String mobile;

  AddItem({
    required this.name,
    required this.pass,
    required this.mail,
    required this.mobile,
  });
}
