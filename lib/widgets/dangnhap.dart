import 'package:flutter/material.dart';

class AuthForm extends StatefulWidget {
  final bool isLogin;
  final VoidCallback onToggle;

  const AuthForm({super.key, required this.isLogin, required this.onToggle});

  @override
  State<AuthForm> createState() => _AuthFormState();
}

class _AuthFormState extends State<AuthForm> {
  final _formKey = GlobalKey<FormState>();

  String email = '';
  String password = '';
  String confirmPassword = '';

  void submit() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(widget.isLogin
              ? 'Đăng nhập thành công!'
              : 'Đăng ký thành công!'),
        ),
      );
       if (widget.isLogin) {
      Future.delayed(const Duration(milliseconds: 300), () {
        // ignore: use_build_context_synchronously
        Navigator.pushReplacementNamed(context, '/home');
      });
    }
  }
  }
  

  @override
  Widget build(BuildContext context) {
    final title = widget.isLogin ? 'Đăng nhập' : 'Đăng ký';

    return Form(
      key: _formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.redAccent,
            ),
          ),
          const SizedBox(height: 20),
          TextFormField(
            key: const ValueKey('email'),
            decoration: const InputDecoration(
              labelText: 'Email',
              prefixIcon: Icon(Icons.email),
              filled: true,
              fillColor: Colors.white10,
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.emailAddress,
            validator: (value) =>
                (value == null || !value.contains('@')) ? 'Email không hợp lệ' : null,
            onSaved: (value) => email = value!,
          ),
          const SizedBox(height: 16),
          TextFormField(
            key: const ValueKey('password'),
            decoration: const InputDecoration(
              labelText: 'Mật khẩu',
              prefixIcon: Icon(Icons.lock),
              filled: true,
              fillColor: Colors.white10,
              border: OutlineInputBorder(),
            ),
            obscureText: true,
            validator: (value) =>
                (value == null || value.length < 6) ? 'Mật khẩu tối thiểu 6 ký tự' : null,
            onSaved: (value) => password = value!,
          ),
          if (!widget.isLogin) ...[
            const SizedBox(height: 16),
            TextFormField(
              key: const ValueKey('confirm'),
              decoration: const InputDecoration(
                labelText: 'Nhập lại mật khẩu',
                prefixIcon: Icon(Icons.lock_outline),
                filled: true,
                fillColor: Colors.white10,
                border: OutlineInputBorder(),
              ),
              obscureText: true,
              validator: (value) =>
                  (value != password) ? 'Mật khẩu không khớp' : null,
            ),
          ],
          const SizedBox(height: 24),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              minimumSize: const Size(double.infinity, 48),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: submit,
            child: Text(title, style: const TextStyle(fontSize: 18)),
          ),
          const SizedBox(height: 12),
          TextButton(
            onPressed: widget.onToggle,
            child: Text(
              widget.isLogin
                  ? 'Chưa có tài khoản? Đăng ký'
                  : 'Đã có tài khoản? Đăng nhập',
              style: const TextStyle(color: Colors.white70),
            ),
          ),
        ],
      ),
    );
  }
}
