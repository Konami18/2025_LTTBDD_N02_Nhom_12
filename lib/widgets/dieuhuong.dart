import 'package:flutter/material.dart';
import '../user/search.dart';
import '../user/save.dart';

class NavBar extends StatelessWidget implements PreferredSizeWidget {
  const NavBar({Key? key}) : super(key: key);

  static bool isLoggedIn = false;

  static final List<String> genres = [
    'Hành động',
    'Tình cảm',
    'Kinh dị',
    'Hài hước',
    'Viễn tưởng',
    'Hoạt hình',
    'Tài liệu',
  ];

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.black,
      elevation: 0,
      titleSpacing: 16,
      title: Row(
        children: [
          const Text(
            "NIXFLET",
            style: TextStyle(
              color: Colors.red,
              fontWeight: FontWeight.bold,
              fontSize: 24,
            ),
          ),
          const SizedBox(width: 30),
          menuItem(
            "Trang chủ",
            () => Navigator.pushNamed(context, '/home'),
          ),
          const SizedBox(width: 20),
          menuItem("Series", () {}),
          const SizedBox(width: 20),
          menuItem("Phim", () {}),
          const SizedBox(width: 20),
          genreDropdown(context),
          const SizedBox(width: 20),

          // ✅ Nút "Về chúng tôi"
          menuItem(
            "Về chúng tôi",
            () => Navigator.pushNamed(context, '/about'),
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.search, size: 26),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SearchPage()),
            );
          },
        ),
        const SizedBox(width: 10),
        IconButton(
          icon: const Icon(Icons.notifications_none, size: 26),
          onPressed: () {},
        ),
        const SizedBox(width: 10),
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SavedPage()),
            );
          },
          child: Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              image: const DecorationImage(
                image: AssetImage('assets/logo.jpg'),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
        isLoggedIn ? _userMenu(context) : _loginButton(context),
        const SizedBox(width: 20),
      ],
    );
  }

  Widget menuItem(String text, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 16,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget genreDropdown(BuildContext context) {
    return PopupMenuButton<String>(
      color: Colors.grey[900],
      offset: const Offset(0, 40),
      itemBuilder: (context) => genres
          .map(
            (genre) => PopupMenuItem<String>(
              value: genre,
              child: Text(
                genre,
                style: const TextStyle(color: Colors.white),
              ),
            ),
          )
          .toList(),
      onSelected: (genre) {
        debugPrint('Thể loại được chọn: $genre');
      },
      child: Row(
        children: const [
          Text(
            'Thể loại',
            style: TextStyle(color: Colors.white, fontSize: 16),
          ),
          Icon(Icons.arrow_drop_down, color: Colors.white),
        ],
      ),
    );
  }

  Widget _loginButton(BuildContext context) {
    return TextButton(
      onPressed: () => Navigator.pushNamed(context, '/'),
      child: const Text(
        "Đăng nhập",
        style: TextStyle(color: Colors.white, fontSize: 16),
      ),
    );
  }

  Widget _userMenu(BuildContext context) {
    return Row(
      children: [
        const SizedBox(width: 10),
        TextButton(
          onPressed: () {
            NavBar.isLoggedIn = false;
            Navigator.pushReplacementNamed(context, '/');
          },
          child: const Text(
            "Đăng xuất",
            style: TextStyle(color: Colors.white),
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(65);
}
