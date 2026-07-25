// class Song {
//   final int? id;
//   final int number;
//   final String title;
//   final String lyrics;
//   final String book;
//
//   Song({
//     this.id,
//     required this.number,
//     required this.title,
//     required this.lyrics,
//     required this.book,
//   });
//
//   Map<String, dynamic> toMap() {
//     return {
//       'id': id,
//       'number': number,
//       'title': title,
//       'lyrics': lyrics,
//       'book': book,
//     };
//   }
//
//   factory Song.fromMap(Map<String, dynamic> map) {
//     return Song(
//       id: map['id'],
//       number: map['number'],
//       title: map['title'],
//       lyrics: map['lyrics'],
//       book: map['book'],
//     );
//   }
// }