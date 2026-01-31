class User {
  final int? id;
  final String name;
  final String email;
  final String password;
  final String createdAt;

  User({
    this.id,
    required this.name,
    required this.email,
    required this.password,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'password': password,
      'created_at': createdAt,
    };
  }

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'],
      name: map['name'],
      email: map['email'],
      password: map['password'],
      createdAt: map['created_at'],
    );
  }
}

class Note {
  final int? id;
  final String title;
  final String content;
  final int userId;
  final String category;
  final String createdAt;
  final String updatedAt;
  final bool isFavorite;

  Note({
    this.id,
    required this.title,
    required this.content,
    required this.userId,
    this.category = 'General',
    required this.createdAt,
    required this.updatedAt,
    this.isFavorite = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'user_id': userId,
      'category': category,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'is_favorite': isFavorite ? 1 : 0,
    };
  }

  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'],
      title: map['title'],
      content: map['content'],
      userId: map['user_id'],
      category: map['category'],
      createdAt: map['created_at'],
      updatedAt: map['updated_at'],
      isFavorite: map['is_favorite'] == 1,
    );
  }
}