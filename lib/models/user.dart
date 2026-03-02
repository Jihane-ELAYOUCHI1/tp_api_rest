class User {
  final int id;
  final String login;
  final String url;
  final String followers_url;
  final String following_url;

  User({
    required this.id,
    required this.login,
    required this.url,
    required this.followers_url,
    required this.following_url,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json['id'],
    login: json['login'] ?? '',
    url: json['url'] ?? '',
    followers_url: json['followers_url'] ?? '',
    following_url: json['following_url'] ?? '',
  );

  Map<String, dynamic> toJson() => {
    'login': login, 'url': url,
    'followers_url': followers_url, 'following_url': following_url,
  };
}
