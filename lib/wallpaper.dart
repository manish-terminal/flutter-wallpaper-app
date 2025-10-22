import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:wallpaper_app/fullscreen.dart';

class Wallpaper extends StatefulWidget {
  const Wallpaper({super.key});

  @override
  State<Wallpaper> createState() => _WallpaperState();
}

class _WallpaperState extends State<Wallpaper> {
void initState() {
    super.initState();
    fetchAPI();
  }
  List images=[];
  int page=1;



  void fetchAPI() async {
    await http
        .get(
          Uri.parse("https://api.pexels.com/v1/curated?per_page=80&page=${page}"),
          headers: {
            "Authorization":
                "oNob8CmJiJRqgMSzCYcESX5VDSDMUEgght3tZDervlv7pwTrWrbxttni",
          },
        )
        .then((value) {
          // print(value.body);
          Map result=jsonDecode(value.body);
          setState(() {
            images=result['photos'];
          });
          print(images.length);
        });
  }
  loadMore()async{
    setState(() {
      page=page+1;
    });
    String url="https://api.pexels.com/v1/curated?per_page=80&page=$page";
        await http
        .get(
          Uri.parse("https://api.pexels.com/v1/curated?per_page=80&page=${page}"),
          headers: {
            "Authorization":
                "oNob8CmJiJRqgMSzCYcESX5VDSDMUEgght3tZDervlv7pwTrWrbxttni",
          },
        )
        .then((value) {
          // print(value.body);
          Map result=jsonDecode(value.body);
          setState(() {
            images.addAll(result['photos']);
          });
          print(images.length);
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Container(
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 2,
                  childAspectRatio: 2 / 3,
                ),
                itemCount: images.length,
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Fullscreen(imgUrl: images[index]['src']['original']),
                        ),
                      );
                    },
                    child: Container(color: Colors.white,
                    child: Image.network(images[index]['src']['portrait'],fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) => loadingProgress == null
                        ? child
                        : Center(
                            child: CircularProgressIndicator(
                              value: loadingProgress.expectedTotalBytes != null
                                  ? loadingProgress.cumulativeBytesLoaded /
                                      loadingProgress.expectedTotalBytes!
                                  : null,
                            ),
                          )
                    ),
                    ),
                  );
                },
              ),
            ),
          ),

          InkWell(
            onTap: (){
              loadMore();
            },
            child: Container(
              height: 60,
              width: double.infinity,
              child: Center(
                child: Text("LOAD MORE", style: TextStyle(color: Colors.black)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
