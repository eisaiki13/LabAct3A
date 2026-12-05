import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'custom_text.dart';

class CustomInformation extends StatelessWidget {
  final String name;
  final String post;
  final String description;
  final String? imageUrl;
  final Widget? icon;

  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl,
    this.icon,
  });

  Widget _buildLeadingVisual() {
    if (icon != null) {
      return SizedBox(
        width: ScreenUtil().setWidth(45),
        height: ScreenUtil().setHeight(45),
        child: Center(child: icon),
      );
    }

    final String url = (imageUrl ?? '').trim();
    if (url.isEmpty) {
      return Icon(
        Icons.info_outline,
        size: ScreenUtil().setSp(32),
        color: Colors.grey,
      );
    }

    if (url.startsWith('http://') || url.startsWith('https://')) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.network(
          url,
          width: ScreenUtil().setWidth(45),
          height: ScreenUtil().setHeight(45),
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => Icon(
            Icons.broken_image,
            size: ScreenUtil().setSp(32),
            color: Colors.grey,
          ),
        ),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.asset(
        url,
        width: ScreenUtil().setWidth(45),
        height: ScreenUtil().setHeight(45),
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => Icon(
          Icons.image_not_supported,
          size: ScreenUtil().setSp(32),
          color: Colors.grey,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: ScreenUtil().setWidth(20),
        vertical: ScreenUtil().setHeight(10),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildLeadingVisual(),
          SizedBox(width: ScreenUtil().setWidth(14)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(13),
                  color: Colors.grey[700] ?? Colors.grey,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(height: ScreenUtil().setHeight(2)),
                CustomText(
                  text: post,
                  fontSize: ScreenUtil().setSp(15),
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
                if (description.isNotEmpty) ...[
                  SizedBox(height: ScreenUtil().setHeight(2)),
                  CustomText(
                    text: description,
                    fontSize: ScreenUtil().setSp(13),
                    color: Colors.grey[600] ?? Colors.grey,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}