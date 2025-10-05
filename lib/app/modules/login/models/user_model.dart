class UserModel{
  final String? name;
  final String? gmail;
  final String? uid;
  final String? imgUrl;

  UserModel(  {required this.name,required this.uid, required this.gmail, required this.imgUrl,});
  factory UserModel.fromJson(Map<String, dynamic> json){
    return UserModel(name: json['name'], uid: json['uid'], gmail: json['gmail'], imgUrl: json['imgUrl']);
  }

  Map<String, dynamic> toJson(){
    return {
      'name':name,
      'gmail':gmail,
      'uid':uid,
      'imgUrl':imgUrl,
    };
  }

}