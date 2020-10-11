import 'package:flutter/material.dart';

class Home_Widget extends StatefulWidget {
  @override
  _Home_WidgetState createState() => _Home_WidgetState();
}

class _Home_WidgetState extends State<Home_Widget> {
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        news(),
        news(),
        news(),
        news(),
        news(),
        news(),
        news(),
        news(),
        news(),
        news(),
        news()
      ],
    );
  }
}

Widget news() {
  return Container(
    decoration: BoxDecoration(color: Colors.grey[100]),
    padding: const EdgeInsets.all(15.0),
    margin: const EdgeInsets.symmetric(vertical: 5.0),
    child: Column(
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.fromLTRB(0, 0, 10, 0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(1000.0),
                child: Image.network(
                    'https://zenithmedicolegal.co.uk/wp-content/uploads/2017/11/team_2-350x450.jpg',
                    fit: BoxFit.cover,
                    width: 55,
                    height: 55),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Автор поста',
                  textAlign: TextAlign.left,
                ),
                Text(
                  '5 часов назад',
                  textAlign: TextAlign.left,
                  style: TextStyle(color: Colors.black54, fontSize: 10),
                ),
              ],
            )
          ],
        ),
        Container(
          margin: const EdgeInsets.symmetric(vertical: 15),
          child: Text(
              "With new version of flutter and material theme u need to use the Padding widgett too in order to have an image that doesn't fill its container. For example if you want to insert a rounded image in the AppBar u must use padding or your image will always be as high as the AppBar. Hope this will help someone"),
        ),
        Container(
          child: Image.network(
              'https://s.fishki.net/upload/users/2017/05/27/237566/7001713c1abc2cd256acf6f6816e063a.jpg'),
        ),
      ],
    ),
  );
}
