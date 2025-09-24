import 'package:assignment13/data.dart';
import 'package:flutter/material.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GridView.builder(
        itemCount: courses.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 3,
          mainAxisSpacing: 10,
          childAspectRatio: 0.560,
        ),
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(2),
            child: Card(
              elevation: 0,
              color: Colors.transparent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
                side: BorderSide(color: Colors.grey[400]!),
              ),
              child: Stack(
                children: [
                  ClipRRect(
                    clipBehavior: Clip.antiAlias,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(10),
                      topRight: Radius.circular(10),
                    ),
                    child: Image.asset(
                      courses[index]['img'],
                      fit: BoxFit.cover,
                      height: 130,
                      width: double.infinity,
                    ),
                  ),
                  Positioned(
                    top: 140,
                    left: 4,
                    child: Row(
                      spacing: 6,
                      children: [
                        Container(
                          padding: EdgeInsets.all(3),
                          color: Colors.grey[200],
                          child: Text(courses[index]['batch']!),
                        ),
                        Container(
                          padding: EdgeInsets.all(3),
                          color: Colors.grey[200],
                          child: Text(
                            courses[index]['seat']!,
                            style: TextStyle(letterSpacing: -1),
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.all(3),
                          color: Colors.grey[200],
                          child: Text(
                            courses[index]['time']!,
                            style: TextStyle(letterSpacing: -1),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    top: 170,
                    left: 0,
                    right: 0,
                    child: Divider(thickness: 1, color: Colors.grey[400]),
                  ),
                  Positioned(
                    top: 175,
                    child: Container(
                      padding: EdgeInsets.all(10),
                      width: 210,
                      color: Colors.transparent,
                      child: Text(
                        courses[index]['title'],
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 290,
                    left: 15,
                    right: 15,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey[200],
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Text(
                            'বিস্তারিত দেখি ',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                          Icon(
                            Icons.arrow_forward,
                            color: Colors.black,
                            size: 20,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
