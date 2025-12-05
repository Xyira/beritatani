// lib/services/news_data.dart

class NewsItem {
  final String title;
  final String source;
  final String url;

  NewsItem({required this.title, required this.source, required this.url});
}

final List<NewsItem> staticNewsData = [
  NewsItem(
    title: 'Inovasi Irigasi Tetes untuk Pertanian Lahan Kering',
    source: 'Kementerian Pertanian - 5 Des 2025',
    url: 'https://example.com/irigasi-tetes', // Ganti dengan link aktual
  ),
  NewsItem(
    title: 'Tren Harga Komoditas Padi Terkini di Pasar Global',
    source: 'Data Pasar Tani - 4 Des 2025',
    url: 'https://example.com/harga-padi',
  ),
  NewsItem(
    title: 'Pengenalan Varietas Unggul Jagung Hibrida Terbaru',
    source: 'Balai Penelitian Pertanian - 3 Des 2025',
    url: 'https://example.com/jagung-hibrida',
  ),
  // Tambahkan data berita lainnya di sini
];