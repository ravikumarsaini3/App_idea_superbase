import 'package:flutter/material.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool isLogin = false;
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height * 1;
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Container(
            //height: height * 0.7,
            margin: EdgeInsets.all(20),
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              //  border: Border.all(color: Colors.purple),
              color: Colors.white30,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 20),
                Container(
                  color: Colors.black38,
                  child: Image.network(
                    cacheHeight: 150,
                    cacheWidth: 150,
                   // color: Colors.black45,
                    fit: BoxFit.cover,
                    'https://www.shutterstock.com/image-vector/vector-cartoon-illustration-woman-sits-260nw-1285226722.jpg',
                   // color: Colors.black54,
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  'Welcome To App Idea',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                Text(
                  'login back to app idea',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.normal),
                ),
          
                SizedBox(height: 20),
                TextFormField(
                  autofocus: true,
                  controller: emailController,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    labelText: 'Email',
                  ),
                ),
                SizedBox(height: 10),
                TextFormField(
                  obscureText: true,
                  autofocus: true,
                  controller: passwordController,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    labelText: 'password',
                  ),
                ),
                Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(onPressed: (){}, child: Text('Forgot Password',style: TextStyle(color: Colors.purple),))),
                SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {
                    isLogin = !isLogin;
                    setState(() {});
                  },
          
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(200, 50),
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.purple,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
          
                  child: Text(
                    isLogin ? 'Login' : 'Register',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                SizedBox(height: 20),
                TextButton(onPressed: (){
                  setState(() {
                    isLogin = !isLogin;
                  });
                }, child: Text(isLogin?'Login your account':'Create your account',style: TextStyle(color: Colors.purple),)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
