
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application/async_module/dark_logic.dart';
import 'package:flutter_application/async_module/gridStyle_logic.dart';
import 'package:flutter_application/async_module/product_detail.dart';
import 'package:flutter_application/async_module/product_mode.dart';
import 'package:flutter_application/async_module/product_service.dart';
import 'package:skeletonizer/skeletonizer.dart'; 
import 'package:provider/provider.dart';


class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _scroller = ScrollController();
  bool _showIcon = false;
  bool _isGridStyle = true;
  bool _dark = false;

  @override
  void initState() {
    super.initState();
    _scroller.addListener(() {
      if(_scroller.position.pixels > 500){
        setState(() {
          _showIcon = true;
        });
      }else{
        setState(() {
          _showIcon = false;
        });
      }
    });
  }
  final _searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {

    _dark = context.watch<DarkLogic>().dark;
    _isGridStyle = context.watch<GridStyleLogic>().isGridStyle;

    return Scaffold(
      appBar: AppBar(title: const Text("Search Screen"),
      actions: [
        IconButton(
          onPressed: (){
              context.read<DarkLogic>().toggleDark();
          },
          icon: Icon(_dark ? Icons.light_mode : Icons.dark_mode),
        ),
        IconButton(
          onPressed: (){
            context.read<GridStyleLogic>().toggleGridStyle();
          },
          icon: Icon(_isGridStyle ? Icons.view_list : Icons.grid_view),
        )
      ],
      ),
      body: _buildBody(),
      floatingActionButton: _showIcon ? _buildFloating(): null,
      ) ;
    
  }
  Widget _buildFloating() {
    return FloatingActionButton(
      shape: CircleBorder(),
      onPressed: (){
        _scroller.animateTo(
          0.0, 
          duration: Duration(microseconds: 500),
          curve: Curves.easeInOut);
      },
     
    );
  }

 
  final _service = ProductService();
  late Future<List<ProductModel>> _futureData = _service.search(_searchController.text.trim(),);

  // Replace _buildBody() with this:
Widget _buildBody() {
  return Column(
    children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
        child: TextField(
          controller: _searchController,
          decoration: InputDecoration(
            hintText: 'Search products...',
            prefixIcon: const Icon(Icons.search),
            suffixIcon: IconButton(
              icon: const Icon(Icons.clear),
              onPressed: () {
                _searchController.clear();
                setState(() {
                  _futureData = _service.search('');
                });
              },
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(vertical: 10),
          ),
          textInputAction: TextInputAction.search,
          onSubmitted: (value) {
            setState(() {
              _futureData = _service.search(value.trim());
            });
          },
        ),
      ),
      Expanded(
        child: RefreshIndicator(
          onRefresh: () async {
            setState(() {
              _futureData = _service.search(_searchController.text.trim());
            });
          },
          child: FutureBuilder<List<ProductModel>>(
            future: _futureData,
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return _buildError(snapshot.error.toString());
              }
              if (snapshot.connectionState == ConnectionState.done) {
                return _buildGridview(snapshot.data);
              } else {
                return _buildLoading();
              }
            },
          ),
        ),
      ),
    ],
  );
}
  Widget _buildError(String error) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Error: $error"),
          FilledButton.icon(
            onPressed: (){
              setState(() {
                _futureData = _service.search(_searchController.text.trim(),);
              });
             },
             label: const Text("Retry"),
            
          
          
          )
        ],
      )
    );
  }
  
  Widget _buildGridview(List<ProductModel>? items) {
    if(items == null ){
      return Center(child: Icon(Icons.list),);
    }
    bool isLandscape = MediaQuery.of(context).orientation == Orientation.landscape;

    double screenWidth = MediaQuery.of(context).size.width;

    return GridView.builder(
      padding:  EdgeInsets.symmetric(
        horizontal: screenWidth > 1200 ? ((screenWidth - 1200) / 2) : 8,
      ),
      controller: _scroller,
      physics: BouncingScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: _isGridStyle ? (isLandscape? 4 : 2) : 1,
        childAspectRatio: _isGridStyle ? 2 / 3 : 5 /4,
        ),
      itemCount: items.length,
      itemBuilder: (context, index){
        final item = items[index];
        return InkWell(
          onTap: (){
            Navigator.of(context).push(
              MaterialPageRoute(builder: (context) => ProductDetailScreen(item))
            );
          },
               child: Card(
          child: Column(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadiusGeometry.circular(8),
                  child: CachedNetworkImage(
                    imageUrl: item.images[0],
                    placeholder: (_,_) => Container(
                      color: Colors.grey,
                    ),
                    errorWidget: (_, _, _) => Container(color: Colors.red),
                    fit: BoxFit.cover,
                    width: double.maxFinite,
                  ),
                )
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(item.title, maxLines: 1, overflow: TextOverflow.ellipsis),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Text("USD ${item.price}", maxLines: 1, overflow: TextOverflow.ellipsis),
              )
            ],
          ),
        )
        );
        
   
      },
      );
  }
  Widget _buildLoading(){
        bool isLandscape =
         MediaQuery.of(context).orientation == Orientation.landscape;
    double screenWidth = MediaQuery.of(context).size.width;

    return Skeletonizer(
      child: GridView.builder(
        padding:  EdgeInsets.symmetric(
          horizontal: screenWidth > 1200 ? ((screenWidth - 1200) / 2) : 8,
        ),
        controller: _scroller,
        physics: BouncingScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: _isGridStyle ? (isLandscape? 4 : 2) : 1,
          childAspectRatio: _isGridStyle ? 2 / 3 : 5 /4,
          ),
        itemCount: 20,
        itemBuilder: (context, index){
          return Card(
            child: Column(
              children: [
                Expanded(
                  child: Container(
                    color: Colors.grey.shade200,  
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text("title title title title title title title title title title title title",
                   maxLines: 1,
                   overflow: TextOverflow.ellipsis
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text("price price ", 
                   maxLines: 1,
                   overflow: TextOverflow.ellipsis
                  ),
                )
              ],
            ),
          );
         }
    )
    );
  }
  

}



