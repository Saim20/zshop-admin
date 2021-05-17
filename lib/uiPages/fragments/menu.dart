import 'package:flutter/material.dart';

class MenuFragment extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: InkWell(
                onTap: () {
                  Navigator.of(context).pushNamed('/add');
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.add,
                      size: 35.0,
                      color: Colors.blue,
                    ),
                    Text(
                      'Add Product',
                      style: TextStyle(
                        fontSize: 25.0,
                        color: Colors.blue,
                      ),
                    )
                  ],
                )),
          ),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: InkWell(
                onTap: () {
                  Navigator.of(context).pushNamed('/search');
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.search,
                      size: 35,
                      color: Colors.blue,
                    ),
                    Text(
                      'Search Product',
                      style: TextStyle(
                        fontSize: 25.0,
                        color: Colors.blue,
                      ),
                    )
                  ],
                )),
          ),
        ],
      ),
    );
  }
}
