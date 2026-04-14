import 'package:flutter/material.dart';
import 'package:prelim/controller/user_controller.dart';
import 'package:prelim/model/user_model.dart';

class UserListScreen extends StatefulWidget {
  const UserListScreen({super.key});

  @override
  State<UserListScreen> createState() => _UserListScreenState();
}

class _UserListScreenState extends State<UserListScreen> {
  final controller = UserController();
  List<User> users = [];
  final nameController = TextEditingController();
  final emailController = TextEditingController();

  // load user
  void loadUsers() async {
    final usersdata = await controller.getUsers();
    setState(() {
      users = usersdata;
    });
  }
  // add user
  void addUser() async {
   if (nameController.text.isEmpty || emailController.text.isEmpty) {
    return;
   }
   final userdata = User(
    name: nameController.text,
    email: emailController.text
    );
    await controller.addUser(userdata);
    nameController.clear();
    emailController.clear();
    loadUsers();
  }

// delete user
void deleteUser(int id) async {
  await controller.deleteUser(id);
  loadUsers();
}

@override
  void initState() {
    super.initState();
    loadUsers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          //form
          TextField(controller: nameController, decoration: const InputDecoration(labelText: 'Name'),),
          TextField(controller: emailController, decoration: const InputDecoration(labelText: 'Email'),),
          ElevatedButton(onPressed:(){
            addUser();
          }, 
          child: Text('Add User')),

          //display our user
          Expanded(
            child: ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, index) {
                final listuser = users[index];
                return ListTile(
                  title: Text(listuser.name),
                  subtitle: Text(listuser.email),
                  trailing: IconButton(onPressed: (){
                    deleteUser(listuser.id!);
                  },
                    icon: Icon(Icons.delete),
                    
                  ),
                );
              },
            ),
          )

        ],
      ),
    );
  }
}