import 'package:flutter/material.dart';

class RegisterPage extends StatelessWidget {

RegisterPage({super.key});

final nama =
TextEditingController();

final email =
TextEditingController();

final password =
TextEditingController();

@override

Widget build(BuildContext context){

return Scaffold(

appBar:

AppBar(

title:

Text("Register"),

),

body:

Padding(

padding:

EdgeInsets.all(20),

child:

Column(

children:[

TextField(

controller:nama,

decoration:

InputDecoration(

labelText:

"Nama"

),

),

TextField(

controller:email,

decoration:

InputDecoration(

labelText:

"Email"

),

),

TextField(

controller:password,

obscureText:true,

decoration:

InputDecoration(

labelText:

"Password"

),

),

SizedBox(height:20),

ElevatedButton(

onPressed:(){},

child:

Text("Daftar"),

),

]

),

),

);

}

}