import 'package:flutter/material.dart';

class Mylogin extends StatefulWidget {
  const Mylogin({super.key});

  @override
  State<Mylogin> createState() => _MyloginState();
}

class _MyloginState extends State<Mylogin> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: NetworkImage(
            'data:image/jpeg;base64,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',
          ),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Stack(
          children: [
            Container(
              padding: EdgeInsets.only(left: 35, top: 130),
              child: Text(
                'welcome\nback',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 33,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            Container(
              padding: EdgeInsets.only(
                top: MediaQuery.of(context).size.height * 0.5,
                right: 35,
                left: 35,
              ),

              child: Column(
                children: [
                  TextField(
                    decoration: InputDecoration(
                      fillColor: Colors.grey.shade100,
                      filled: true,
                      hintText: 'email',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  SizedBox(height: 30),
                  TextField(
                    obscureText: true,
                    decoration: InputDecoration(
                      fillColor: Colors.grey.shade100,
                      filled: true,
                      hintText: 'password',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  SizedBox(height: 40),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'sign in',
                        style: TextStyle(
                          color: Color(0xff4c505b),

                          fontSize: 27,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      CircleAvatar(
                        radius: 30,
                        backgroundColor: Color(0xff4c505b),
                        child: IconButton(
                          color: Colors.white,
                          onPressed: () {},
                          icon: Icon(Icons.arrow_forward),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 40),
                  Row(
                    children: [
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          'Sign Up',
                          style: TextStyle(
                            decoration: TextDecoration.underline,
                            color: Colors.blue,
                          ),
                        ),
                      ),
                      Spacer(),
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          'forget password',
                          style: TextStyle(
                            decoration: TextDecoration.underline,
                            color: Colors.blue,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
