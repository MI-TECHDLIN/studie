class UserModel {
  UserModel({
    required this.id,
    required this.fullname,
    required this.emailaddress,
    required this.time,
  });
  String id;
  String? fullname;

  String? emailaddress;
  DateTime time;

  Map<String, dynamic> toJson() {
    '''

this converts a dart object to json
''';
    return {
      'id': id,
      'fullname': fullname,
      'emailaddreess': emailaddress,
      'time': time,
    };
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    '''

this converts an input it can be json or any data type to dart object and the cool stuff about this factory makes it easy for the inputs to be transformed and refrastured


''';
    return UserModel(
      id: json['id'],
      fullname: json['fullname'],
      emailaddress: json[''],
      time: json['time'],
    );
  }

  UserModel copywith(String? name, String? email) {
    '''
updating values in an object by creating a new variables
''';
    return UserModel(
      id: id,
      fullname: name ?? fullname,
      emailaddress: email ?? emailaddress,
      time: time,
    );
  }
}

UserModel jon = UserModel(
  id: 'dd',
  fullname: 'john',
  emailaddress: 'email',
  time: DateTime.now(),
);

void main() {
  var lol = jon.toJson();

  print(lol);

  var update = jon.copywith('caleb', 'halleluyah');
  print(update.toJson());
}
