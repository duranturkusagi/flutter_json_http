import 'package:flutter/material.dart';
import 'package:flutter_json_http/user_model.dart';
import 'package:dio/dio.dart';

class RemoteApi extends StatefulWidget {
  const RemoteApi({super.key});

  @override
  State<RemoteApi> createState() => _RemoteApiState();
}

class _RemoteApiState extends State<RemoteApi> {
  Future<List<User>> _getUserList() async {
    try {
      final response = await Dio().get(
        'https://jsonplaceholder.typicode.com/users',
      );

      List<User> userList = [];

      if (response.statusCode == 200) {
        userList = (response.data as List)
            .map((e) => User.fromJson(e))
            .toList();
      }
      return userList;
    } on DioException catch (e) {
      return Future.error(e.message.toString());
    }
  }
  late Future<List<User>> userList;

  @override
  void initState() {
    super.initState();
    userList = _getUserList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Remote Api with Dio")),
      body: FutureBuilder<List<User>>(
        future: userList,
        builder: (BuildContext context, AsyncSnapshot snapshot) {
          if (snapshot.hasData) {
            List<User> userList = snapshot.data;
            return ListView.builder(
              itemCount: userList.length,
              itemBuilder: (BuildContext context, int index) {
                User user = userList[index];
                return ListTile(
                  title: Text(user.email),
                  subtitle: Text(user.address.toString()),
                  leading: Text(user.id.toString()),
                );
              },
            );
          } else if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          } else {
            return CircularProgressIndicator();
          }
        },
      ),
    );
  }
}
