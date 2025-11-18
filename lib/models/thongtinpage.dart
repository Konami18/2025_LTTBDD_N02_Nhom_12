import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Về chúng tôi"),
        backgroundColor: Colors.redAccent.shade700,
        centerTitle: true,
        elevation: 8,
        // ignore: deprecated_member_use
        shadowColor: Colors.redAccent.withOpacity(0.4),
      ),
      body: Stack(
        children: [
          Opacity(
            opacity: 0.15,
            child: Image.asset(
              "assets/background.jpg",
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),
          ),
          SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 3.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "NHÓM 12 - DỰ ÁN NIXFLET",
                  style: GoogleFonts.bebasNeue(
                    fontSize: 24.sp,
                    color: Colors.redAccent,
                    letterSpacing: 2,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 2.h),
                _infoCard(),
                SizedBox(height: 3.h),
                _teamCard(),
                SizedBox(height: 4.h),
                Text(
                  "© 2025 Nhóm 12 - Trường Đại học Phenikaa",
                  style: TextStyle(
                    color: Colors.grey[500],
                    fontSize: 15.sp,
                    fontStyle: FontStyle.italic,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoCard() {
    return Container(
      width: 100.w,
      decoration: BoxDecoration(
        // ignore: deprecated_member_use
        color: Colors.grey[900]?.withOpacity(0.9),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.redAccent, width: 1.2),
        boxShadow: [
          BoxShadow(
            // ignore: deprecated_member_use
            color: Colors.redAccent.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: EdgeInsets.all(3.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Thông tin dự án:",
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: Colors.redAccent,
            ),
          ),
          SizedBox(height: 1.h),
          Text(
            "• Tên đề tài: Web xem phim Nixflet\n"
            "• Môn học: Lập trình Mobile\n"
            "• Giảng viên hướng dẫn: Nguyễn Văn A\n"
            "• Công nghệ: Flutter, Dart, Google Fonts, Responsive Sizer",
            style: TextStyle(fontSize: 16.sp, color: Colors.grey[300]),
          ),
        ],
      ),
    );
  }

  Widget _teamCard() {
    final members = [
      {"name": "Phạm Văn Duy", "role": "Trưởng nhóm", "image": "assets/logo.jpg"},
    
    ];

    return Container(
      width: 100.w,
      decoration: BoxDecoration(
        // ignore: deprecated_member_use
        color: Colors.grey[850]?.withOpacity(0.9),
        borderRadius: BorderRadius.circular(16),
        // ignore: deprecated_member_use
        border: Border.all(color: Colors.redAccent.withOpacity(0.6)),
      ),
      padding: EdgeInsets.all(3.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Thành viên nhóm:",
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: Colors.redAccent,
            ),
          ),
          SizedBox(height: 2.h),
          ...members.map((m) => _memberItem(m["name"]!, m["role"]!, m["image"]!)),
        ],
      ),
    );
  }

  Widget _memberItem(String name, String role, String imagePath) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 1.h),
      decoration: BoxDecoration(
        // ignore: deprecated_member_use
        color: Colors.black.withOpacity(0.6),
        borderRadius: BorderRadius.circular(12),
        // ignore: deprecated_member_use
        border: Border.all(color: Colors.redAccent.withOpacity(0.4)),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundImage: AssetImage(imagePath),
          radius: 24,
        ),
        title: Text(
          name,
          style: TextStyle(color: Colors.white, fontSize: 17.sp, fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          role,
          style: TextStyle(color: Colors.grey[400], fontSize: 15.sp),
        ),
      ),
    );
  }
}
