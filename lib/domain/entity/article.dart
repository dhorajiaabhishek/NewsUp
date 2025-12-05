class Article {
  const Article({
    this.title = '',
    this.urlToImage = '',
    this.publishedAt = '',
    this.description = '',
    this.url = '',
  });

  final String title;
  final String urlToImage;

  final String publishedAt;

  final String description;

  final String url;
}
