import 'dart:convert';
import 'package:flutter/material.dart';

class Movie {
  final String title;
  final String posterUrl;

  final String description;
  final String year;
  final String genre;
  final String duration;

  Movie({
    required this.title,
    required this.posterUrl,
    this.description = 'Không có mô tả cho phim này.',
    this.year = 'T13',
    this.genre = 'Chưa phân loại',
    this.duration = 'Không rõ',
  });

  // ✅ đặt bên trong class
  bool get isBase64 {
    return posterUrl.length > 100; // hoặc kiểm tra prefix base64
  }

  // ✅ đặt bên trong class
  Widget buildPoster({
    double? width,
    double? height,
    BoxFit fit = BoxFit.cover,
  }) {
    if (isBase64) {
      return Image.memory(
        base64Decode(posterUrl),
        width: width,
        height: height,
        fit: fit,
      );
    } else {
      return Image.asset(
        posterUrl,
        width: width,
        height: height,
        fit: fit,
      );
    }
  }
}

// Hàng 1
final List<Movie> moviesNext = [
  Movie(
    title: 'One Punch Man',
    posterUrl: 'assets/duy1.jpg',
    description:
        'Một siêu anh hùng có thể đánh bại bất kỳ đối thủ nào chỉ bằng một cú đấm, '
        'nhưng lại cảm thấy chán nản vì bản thân không có đối thủ nào có thể chịu được đòn tấn công thứ 2 của mình, '
        'cô đơn, lạc lõng chính là thứ mà Saitama - anh hùng mạnh nhất thế giới đang phải trải qua.',
    year: '2015',
    genre: 'Hành động',
    duration: '12 tập',
  ),
  Movie(
    title: 'Resleeve',
    posterUrl: 'assets/duy10.jpg',
    description:
        'Câu chuyện về một thế giới nơi con người có thể thay đổi cơ thể của mình.',
    year: '2022',
    genre: 'Khoa học viễn tưởng, Hành động',
    duration: '10 tập',
  ),
  Movie(
    title: 'Spy x Family',
    posterUrl: 'assets/duy3.jpg',
    description:
        'Câu chuyện về một gia đình đặc biệt với những bí mật riêng.',
    year: '2022',
    genre: 'Hài hước, Hành động, Kỳ ảo',
    duration: '25 tập',
  ),
  Movie(
    title: 'Sakamoto',
    posterUrl: 'assets/duy4.jpg',
    description:
        'Câu chuyện về một học sinh trung học với tài năng đặc biệt.',
    year: '2016',
    genre: 'Hài hước, Học đường',
    duration: '12 tập',
  ),
  Movie(
    title: 'Kaiju No.8',
    posterUrl: 'assets/duy5.jpg',
    description:
        'Câu chuyện về một người đàn ông biến thành quái vật để bảo vệ thành phố.',
    year: '2020',
    genre: 'Hành động, Kỳ ảo',
    duration: '12 tập',
  ),
  Movie(
    title: 'Cyberpunk',
    posterUrl: 'assets/duy6.jpg',
    description:
        'Câu chuyện diễn ra trong một thế giới tương lai đầy công nghệ.',
    year: '2022',
    genre: 'Hành động, Khoa học viễn tưởng',
    duration: '10 tập',
  ),
  Movie(
    title: 'Cao Ốc Đẫm Máu',
    posterUrl: 'assets/duy7.jpg',
    description:
        'Câu chuyện về một nhóm người bị mắc kẹt trong một tòa nhà bị tấn công.',
    year: '2021',
    genre: 'Hành động, Kinh dị',
    duration: '8 tập',
  ),
  Movie(
    title: 'Attack On Titan',
    posterUrl: 'assets/duy8.jpg',
    description:
        'Câu chuyện về cuộc chiến giữa nhân loại và những sinh vật khổng lồ.',
    year: '2013',
    genre: 'Hành động, Kỳ ảo',
    duration: '25 tập',
  ),
  Movie(
    title: 'Mashle',
    posterUrl: 'assets/duy9.jpg',
    description:
        'Câu chuyện về một thế giới phép thuật nơi một cậu bé không có phép thuật phải chiến đấu.',
    year: '2021',
    genre: 'Hành động, Hài hước',
    duration: '12 tập',
  ),
  Movie(
    title: 'Demon Slayer: Kimetsu no Yaiba',
    posterUrl: 'assets/duy2.jpg',
    description:
        'Câu chuyện về cậu bé Tanjiro chiến đấu chống lại quỷ để cứu em gái.',
    year: '2019',
    genre: 'Phiêu lưu, Hành động, Kỳ ảo',
    duration: '26 tập',
  ),
];

// Hàng 2
final List<Movie> moviesSuggest = [
  Movie(
    title: 'Thế Giới Không Lối Thoát',
    posterUrl: 'assets/phu1.jpg',
    description:
        'Trong một tương lai không xa, Trái Đất đã trở thành một nơi hoang tàn sau một thảm họa toàn cầu. '
        'Những người sống sót phải đối mặt với những thử thách khắc nghiệt để tồn tại trong thế giới mới này.',
  ),
  Movie(
    title: 'Tài Xế Ẩn Danh',
    posterUrl: 'assets/phu2.jpg',
    description:
        'Câu chuyện về một tài xế taxi phải chiến đấu để bảo vệ khách hàng của mình.',
    year: '2020',
    genre: 'Hành động, Kinh dị',
    duration: '12 tập',
  ),
  Movie(
    title: 'Venom',
    posterUrl: 'assets/phu3.jpg',
    description:
        'Câu chuyện về một nhà báo bị chiếm hữu bởi một sinh vật ngoài hành tinh.',
    year: '2018',
    genre: 'Hành động, Khoa học viễn tưởng',
    duration: '10 tập',
  ),
  Movie(
    title: 'Kẻ Huỷ Diệt',
    posterUrl: 'assets/phu4.jpg',
    description:
        'Câu chuyện về một người máy được gửi về quá khứ để bảo vệ tương lai.',
    year: '1984',
    genre: 'Hành động, Khoa học viễn tưởng',
    duration: '12 tập',
  ),
  Movie(
    title: 'Transformer - Kỷ Nguyên Huỷ Diệt',
    posterUrl: 'assets/phu5.jpg',
    description:
        'Câu chuyện về cuộc chiến giữa các robot biến hình và con người.',
    year: '2014',
    genre: 'Hành động, Khoa học viễn tưởng',
    duration: '12 tập',
  ),
  Movie(
    title: 'Godzilla',
    posterUrl: 'assets/phu6.jpg',
    description:
        'Câu chuyện về một sinh vật khổng lồ xuất hiện và tàn phá thành phố.',
    year: '2014',
    genre: 'Hành động, Khoa học viễn tưởng',
    duration: '12 tập',
  ),
  Movie(
    title: 'Kill Book Sun',
    posterUrl: 'assets/phu7.jpg',
    description:
        'Câu chuyện về một sát thủ phải đối mặt với quá khứ của mình.',
    year: '2020',
    genre: 'Hành động, Kinh dị',
    duration: '12 tập',
  ),
  Movie(
    title: 'Carter',
    posterUrl: 'assets/phu8.jpg',
    description:
        'Câu chuyện về một người đàn ông tỉnh dậy với một nhiệm vụ bí ẩn.',
    year: '2022',
    genre: 'Hành động, Kinh dị',
    duration: '12 tập',
  ),
  Movie(
    title: 'Hulk',
    posterUrl: 'assets/phu9.jpg',
    description:
        'Câu chuyện về một nhà khoa học bị biến thành quái vật.',
    year: '2003',
    genre: 'Hành động, Khoa học viễn tưởng',
    duration: '12 tập',
  ),
  Movie(
    title: 'Diệp Vấn',
    posterUrl: 'assets/phu10.jpg',
    description:
        'Câu chuyện về một võ sư phải đối mặt với những kẻ thù mạnh mẽ.',
    year: '2015',
    genre: 'Hành động, Võ thuật',
    duration: '12 tập',
  ),
];

// Hàng 3
final List<Movie> moviesTrending = [
  Movie(title: 'Wednesday', posterUrl: 'assets/phimpho.jpg'),
  Movie(title: 'Squid Game', posterUrl: 'assets/phimpho.jpg'),
  Movie(title: 'The Glory', posterUrl: 'assets/phimpho.jpg'),
  Movie(
    title: 'All of Us Are Dead',
    posterUrl: 'assets/phimpho.jpg',
  ),
  Movie(title: 'Sweet Home', posterUrl: 'assets/phimpho.jpg'),
  Movie(title: 'duy', posterUrl: 'assets/phimpho.jpg'),
  Movie(
    title: 'Extraordinary Attorney Woo',
    posterUrl: 'assets/phimpho.jpg',
  ),
  Movie(title: 'Kingdom', posterUrl: 'assets/phimpho.jpg'),
  Movie(title: 'Hellbound', posterUrl: 'assets/phimpho.jpg'),
  Movie(title: 'My Name', posterUrl: 'assets/phimpho.jpg'),
];

// Hàng 4
final List<Movie> moviesKorea = [
  Movie(
    title: 'Crash Landing on You',
    posterUrl: 'assets/phimpho.jpg',
  ),
  Movie(title: 'Itaewon Class', posterUrl: 'assets/phimpho.jpg'),
  Movie(
    title: 'Hotel Del Luna',
    posterUrl: 'assets/phimpho.jpg',
  ),
  Movie(title: 'Inception', posterUrl: 'assets/phimpho.jpg'),
  Movie(title: 'trung', posterUrl: 'assets/phimpho.jpg'),
  Movie(title: 'Start-Up', posterUrl: 'assets/phimpho.jpg'),
  Movie(title: 'Goblin', posterUrl: 'assets/phimpho.jpg'),
  Movie(
    title: 'My Love From the Star',
    posterUrl: 'assets/phimpho.jpg',
  ),
  Movie(title: 'Reply 1988', posterUrl: 'assets/phimpho.jpg'),
  Movie(
    title: 'Hometown Cha-Cha-Cha',
    posterUrl: 'assets/phimpho.jpg',
  ),
];

final List<Movie> movies = [
  ...moviesNext,
  ...moviesSuggest,
  ...moviesTrending,
  ...moviesKorea,
];
List<Movie> savedMovies = [];
