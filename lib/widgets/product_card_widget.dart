import 'package:flutter/material.dart';

class ProductCardWidget extends StatelessWidget {
  String? leading, title, subtitle;
  Icon? icon;
  VoidCallback? onClickIcon;
  ProductCardWidget({super.key,
    this.title,
    this.icon,
    this.leading,
    this.subtitle,
    this.onClickIcon
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(right: 16, left: 16, top: 5),
      padding: EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: Colors.black12,
        borderRadius: BorderRadius.all(
          Radius.circular(10)
        )
      ),
      child: ListTile(
        leading: Text(leading??"", style: TextStyle(fontSize: 18),),
        title: Text(title??""),
        subtitle: Text(subtitle??""),
        trailing: GestureDetector(
          onTap: onClickIcon,
            child: icon
        ),
      ),
    );
  }
}
