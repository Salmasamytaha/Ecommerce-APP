import 'package:ecommerce/favorite/favoritecubit/favorite_cubit.dart';
import 'package:ecommerce/favorite/favoritemodel/favorite_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../widgets/bottom_navbar.dart';

class FavoritePage extends StatefulWidget {
  const FavoritePage({super.key});
  @override
  State<FavoritePage> createState() => _FavoritePageState();
}
class _FavoritePageState extends State<FavoritePage> {
  @override
  void initState(){
    super.initState();
    context.read<FavoriteCubit>().loadFavorites();
}
@override
  Widget build(BuildContext context) {
    final width = 1.sw;
    final height = 1.sh;
    final colorScheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return SafeArea(child: Scaffold(
      bottomNavigationBar: const BottomNavBar( currentIndex: 2,),
      appBar: AppBar(title: Text('Favorites'),centerTitle: true,),
      body: BlocBuilder<FavoriteCubit,List<FavoriteItem>>(
         builder: (context,list){
           if(list.isEmpty){
             return Center(
               child: Text('No favorites yet',style: TextStyle(fontSize: 16.sp),),
             );
           }
          return Padding(
             padding: EdgeInsets.symmetric(horizontal: width*0.04,vertical: height*0.01),
            child: ListView.separated(
              itemCount: list.length,
              separatorBuilder: (_, __)=>SizedBox(height: height*0.01 ,),
              itemBuilder: (_,i){
                final f = list[i];
                return Container(
                  height: height*0.12,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Theme.of(context).cardColor,
                    boxShadow: [BoxShadow(
                      color: Colors.black12,
                      blurRadius: 4,
                      offset: Offset(0, 2),
                    ),],
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.horizontal(left: Radius.circular(12)),
                        child: Image.network(
                          f.thumbnail,
                          width: width*0.25,
                          height: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      SizedBox(width: width*0.04,),
                      Expanded(child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            f.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: width*0.045,
                              fontWeight:   FontWeight.bold,

                            ),
                          ),
                          SizedBox(height: height * 0.005),
                          Text('\$${f.price.toStringAsFixed(2)}',style:
                            TextStyle(
                              fontSize: width*0.04,
                              color: Colors.amber,
                              fontWeight: FontWeight.w600,
                            ),),

                        ],
                      ),),
                      IconButton(onPressed: ()=>context.read<FavoriteCubit>().toggleFavorite(f),
                          icon:Icon(Icons.delete,color: Colors.red,size: width*0.06,)),
                    ],
                  ),
                );
              },
            ),
           );
         },
      ),
    ));
  }
}
