import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:wallpaper_manager_plus/wallpaper_manager_plus.dart' as WallpaperManager;

class Fullscreen extends StatefulWidget {
  final String imgUrl;
  const Fullscreen({super.key, required this.imgUrl});

  @override
  State<Fullscreen> createState() => _FullscreenState();
}

class _FullscreenState extends State<Fullscreen> {
  void setWallpaper(String url)async {
    // //logic to set wallpaper
    // int location=WallpaperManager.WallpaperManagerPlus.homeScreen;
    // var file=DefaultCacheManager().getSingleFile(url);
    // file.then((value) {
    // //  await WallpaperManager.WallpaperManagerPlus.setWallpaperFromFile(value.path, location);
    // });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: Image.network(widget.imgUrl),
            ),
          ),
          Container(    child:       InkWell(
            onTap: (){
              //load more function
              setWallpaper(widget.imgUrl);
            },
            child: Container(
              height: 60,
              width: double.infinity,
              child: Center(
                child: Text("Set Wallpaper", style: TextStyle(color: Colors.black)),
              ),
            ),
          ),)
        ],
      ),
    );
  }
}