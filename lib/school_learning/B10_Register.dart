import 'package:flutter/material.dart';

class B10_Register extends StatefulWidget {
  const B10_Register({super.key});

  @override
  State<B10_Register> createState() => _B10_RegisterState();
}

class _B10_RegisterState extends State<B10_Register> {
  String username = '';
  String email = '';
  String password = '';
  String confirmpass = '';

  String? userError;
  String? emailError;
  String? passError;
  String? confirmError;

  bool _eyeP = true;
  bool _eyeC = true; //_eye là kiểu private
  void register() {
    setState(() {
      userError = username.isEmpty ? 'Vui lòng nhập họ tên' : null;
      emailError = email.isEmpty ? 'Vui lòng nhập email' : null;
      passError = password.isEmpty ? 'Vui lòng nhập mật khẩu' : null;
      if (confirmpass.isEmpty)
        confirmError = "Vui lòng xác nhận mật khẩu";
      else if (confirmpass != password)
        confirmError = "Mật khẩu không đúng";
      else {
        confirmError = null;
      }
      if (userError == null &&
          emailError == null &&
          passError == null &&
          confirmError == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Đăng ký tài khoản thành công',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            backgroundColor: Colors.green,
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text(
          'Form đăng ký tài khoản',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                decoration: InputDecoration(
                  labelText: 'Họ tên',
                  errorText: userError,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  prefixIcon: Icon(Icons.person),
                ),
                onChanged: (value) {
                  setState(() {
                    username = value;
                  });
                },
              ),
              SizedBox(height: 20),
              TextField(
                decoration: InputDecoration(
                  labelText: 'Email',
                  errorText: emailError,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  prefixIcon: Icon(Icons.email),
                ),
                onChanged: (value) {
                  setState(() {
                    email = value;
                  });
                },
              ),
              SizedBox(height: 20),
              TextField(
                obscureText: _eyeP,
                decoration: InputDecoration(
                  labelText: 'Mật khẩu',
                  errorText: passError,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  prefixIcon: Icon(Icons.lock),
                  suffixIcon: IconButton(
                    icon: Icon(_eyeP ? Icons.remove_red_eye : Icons.visibility),
                    onPressed: () {
                      setState(() {
                        _eyeP = !_eyeP;
                      });
                    },
                  ),
                ),
                onChanged: (value) {
                  setState(() {
                    password = value;
                  });
                },
              ),
              SizedBox(height: 20),
              TextField(
                obscureText: _eyeC,
                decoration: InputDecoration(
                  labelText: 'Xác nhận mật khẩu',
                  errorText: confirmError,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),

                  prefixIcon: Icon(Icons.lock),
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        _eyeC = !_eyeC;
                      });
                    },
                    icon: Icon(_eyeC ? Icons.remove_red_eye : Icons.visibility),
                  ),
                ),
                onChanged: (value) {
                  setState(() {
                    confirmpass = value;
                  });
                },
              ),
              SizedBox(height: 150),
              ElevatedButton.icon(
                onPressed: register,
                icon: Icon(Icons.person_add, color: Colors.white),
                label: Text(
                  'Đăng ký',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
