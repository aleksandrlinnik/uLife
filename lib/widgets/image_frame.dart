import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:transparent_image/transparent_image.dart';
import 'package:u_life/main.dart';
import 'package:u_life/pages/home.dart';

class MyCustomRoute<T> extends MaterialPageRoute<T> {
  MyCustomRoute({WidgetBuilder builder, RouteSettings settings})
      : super(builder: builder, settings: settings);

  @override
  Widget buildTransitions(BuildContext context, Animation<double> animation,
      Animation<double> secondaryAnimation, Widget child) {
    // if (settings.isInitialRoute)
    //   return child;
    return FadeTransition(opacity: animation, child: child);
  }
}

class ImageFrame extends StatefulWidget {
  final String path;

  ImageFrame(this.path);

  @override
  _ImageFrame createState() => _ImageFrame(path);
}

class _ImageFrame extends State<ImageFrame> {
  final String path;
  bool foolScrin;
  double _scaleFactor = 1.0;
  double _baseScaleFactor = 1.0;
  _ImageFrame(this.path) {
    foolScrin = true;
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: 3,
        initialIndex: 1,
        child: Scaffold(
            appBar: foolScrin
                ? AppBar(
                    automaticallyImplyLeading: false,
                    iconTheme: IconThemeData(
                      color: MyApp.Color_text,
                    ),
                    backgroundColor: MyApp.Color_background,
                    title: Row(
                      children: [
                        TextButton(
                            child: Icon(
                              Icons.keyboard_backspace,
                              color: MyApp.Color_text,
                            ),
                            onPressed: () {
                              Navigator.pop(context);
                            }),
                        Text(
                          '723 из 723',
                          style: TextStyle(color: MyApp.Color_text),
                        ),
                      ],
                    ),
                    actions: [
                      TextButton(
                          child: Icon(
                            Icons.list,
                            color: MyApp.Color_text,
                          ),
                          onPressed: () {
                            Navigator.pop(context);
                          }),
                    ],
                  )
                : PreferredSize(
                    child: Container(),
                    preferredSize: Size(0.0, 0.0),
                  ),
            body: Row(
              children: [
                GestureDetector(
                    onScaleStart: (details) {
                      _baseScaleFactor = _scaleFactor;
                    },
                    onScaleUpdate: (details) {
                      setState(() {
                        _scaleFactor = _baseScaleFactor * details.scale;
                      });
                      print(_scaleFactor);
                    },
                    child: SizedBox.fromSize(
                        size: Size.fromWidth(MediaQuery.of(context).size.width),
                        child: Container(
                            color: Colors.black,
                            child: InteractiveViewer(
                                panEnabled: true, // Set it to false
                                boundaryMargin: EdgeInsets.all(0),
                                minScale: 1.0,
                                maxScale: 5,
                                child: FadeInImage.memoryNetwork(
                                  fit: BoxFit.fitHeight,
                                  placeholder: kTransparentImage,
                                  image: path,
                                )))),
                    onDoubleTap: () async {
                      if (!foolScrin)
                        await SystemChrome.setEnabledSystemUIOverlays(
                            SystemUiOverlay.values);
                      else
                        await SystemChrome.setEnabledSystemUIOverlays([]);
                      setState(() {});

                      setState(() {
                        foolScrin = !foolScrin;
                      });
                    })
              ],
            )));
  }
}
