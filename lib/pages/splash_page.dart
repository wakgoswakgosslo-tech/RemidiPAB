import 'package:flutter/material.dart';

class SplashPage extends StatefulWidget {

const SplashPage({super.key});

@override

State<SplashPage> createState()
=> _SplashPageState();

}

class _SplashPageState
extends State<SplashPage>{

@override

void initState(){

super.initState();

Future.delayed(

Duration(seconds:3),

(){

Navigator.pushReplacementNamed(

context,

'/login'

);

}

);

}

@override

Widget build(BuildContext context){

return Scaffold(

body:

Center(

child:

Column(

mainAxisAlignment:

MainAxisAlignment.center,

children:[

FlutterLogo(size:100),

SizedBox(height:20),

CircularProgressIndicator(),

]

)

)

);

}

}