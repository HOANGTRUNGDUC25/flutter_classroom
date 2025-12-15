import 'package:flutter/material.dart';

class B9_login extends StatefulWidget {
  const B9_login({super.key});

  @override
  State<B9_login> createState() => _B9_loginState();
}

class _B9_loginState extends State<B9_login> {
  String username = '';
  String passWord = '';
  bool _eye = true;

  String? userError;
  String? passError;

  void login() {
    setState(() {
      userError = username.isEmpty ? 'Vui lòng nhập tên người dùng' : null;
      passError = passWord.isEmpty ? 'Vui lòng nhập mật khẩu' : null;

      if (userError == null && passError == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Đăng nhập thành công',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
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
          'Form Đăng nhập',
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: Colors.black,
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
                  labelText: 'Tên người dùng',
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
                obscureText: _eye, // tiện ích có sẳn của flutter
                decoration: InputDecoration(
                  labelText: 'Mật khẩu',
                  errorText: passError, // gọi passError để hiện thị cảnh báo
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  prefixIcon: Icon(Icons.lock),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _eye ? Icons.remove_red_eye : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() {
                        _eye = !_eye;
                      });
                    },
                  ),
                ),
                onChanged: (value) {
                  setState(() {
                    passWord = value;
                  });
                },
              ),
              SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: login,
                icon: Icon(Icons.login, color: Colors.white),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                label: Text(
                  'Đăng nhập',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
