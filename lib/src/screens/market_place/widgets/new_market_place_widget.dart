import 'package:flutter/material.dart';
import 'package:msvn/main.dart';

// tin tức
class NewsWidget extends StatelessWidget {
  List<NewsItem> newsItems = [
    NewsItem(
      source: 'BH',
      timeAgo: '1 giờ trước',
      title:
          'Trung Quốc siết chặt hơn điều tra chống trợ cấp với sản phẩm sữa nhập khẩu từ EU',
    ),
    NewsItem(
      source: 'TBKTSG',
      timeAgo: '1 giờ trước',
      title: 'Thị trường gọi tên "cổ phiếu vua": Ai dẫn đầu, ai tăng lỗ?',
    ),
    NewsItem(
      source: 'DTCK',
      timeAgo: '1 giờ trước',
      title:
          'Lãi bán niên của Xây dựng 47 (C47) gấp 10,8 lần cùng kỳ, giá cổ phiếu tăng trúc cao nhất 3 năm',
      stockSymbol: 'C47',
      stockPercentage: 6.70,
      imageUrl:
          'https://images2.thanhnien.vn/528068263637045248/2024/1/25/e093e9cfc9027d6a142358d24d2ee350-65a11ac2af785880-17061562929701875684912.jpg',
    ),
  ];

  NewsWidget({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Color(0xFF2A2A2A),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            spreadRadius: 0,
            blurRadius: 15,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          _buildHeader(),

          // News List
          ...newsItems.asMap().entries.map((entry) {
            int index = entry.key;
            NewsItem item = entry.value;
            return _buildNewsItem(item, index == newsItems.length - 1);
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            LocaleKeys.news.tr(),
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          Icon(
            Icons.chevron_right,
            color: Colors.white70,
            size: 24,
          ),
        ],
      ),
    );
  }

  Widget _buildNewsItem(NewsItem item, bool isLast) {
    return Container(
      decoration: BoxDecoration(
        border: isLast
            ? null
            : Border(
                bottom: BorderSide(
                  color: Colors.white.withOpacity(0.1),
                  width: 0.5,
                ),
              ),
      ),
      child: InkWell(
        onTap: () {
          // Handle news item tap
        },
        borderRadius: isLast
            ? BorderRadius.only(
                bottomLeft: Radius.circular(12),
                bottomRight: Radius.circular(12),
              )
            : null,
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Source and time
                    Row(
                      children: [
                        Text(
                          item.source,
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.symmetric(horizontal: 7),
                          width: 1,
                          height: 10,
                          decoration: BoxDecoration(
                            color: Colors.white54,
                          ),
                        ),
                        Text(
                          item.timeAgo,
                          style: TextStyle(
                            color: Colors.white54,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8),
                    // Title
                    Text(
                      item.title,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        height: 1.4,
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),

                    // Stock info (if available)
                    if (item.stockSymbol != null) ...[
                      SizedBox(height: 12),
                      Row(
                        children: [
                          Text(
                            item.stockSymbol!,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(width: 8),
                          Text(
                            '+${item.stockPercentage!.toStringAsFixed(2)}%',
                            style: TextStyle(
                              color: Color(0xFF4CAF50),
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),

              // Image (if available)
              if (item.imageUrl != null) ...[
                SizedBox(width: 12),
                Container(
                  width: 60,
                  height: 60,
                  margin: EdgeInsets.only(right: 8, top: 24),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        spreadRadius: 0,
                        blurRadius: 8,
                        offset: Offset(0, 2),
                      ),
                    ],
                    image: item.imageUrl!.isNotEmpty
                        ? DecorationImage(
                            image: NetworkImage(item.imageUrl!),
                            fit: BoxFit.cover,
                          )
                        : null,
                    color: item.imageUrl!.isEmpty ? Colors.grey[600] : null,
                  ),
                  child: item.imageUrl!.isEmpty
                      ? Icon(Icons.image, color: Colors.grey[400])
                      : null,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

// Model class cho news item
class NewsItem {
  final String source;
  final String timeAgo;
  final String title;
  final String? stockSymbol;
  final double? stockPercentage;
  final String? imageUrl;

  NewsItem({
    required this.source,
    required this.timeAgo,
    required this.title,
    this.stockSymbol,
    this.stockPercentage,
    this.imageUrl,
  });
}
