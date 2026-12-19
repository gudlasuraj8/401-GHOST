import 'dart:convert';
import 'dart:math';
import 'package:crypto/crypto.dart';
import 'store.dart';

class ApiError implements Exception {
  ApiError(this.code,this.message);
  final int code;
  final String message;
}
Never fail(int code,String message)=>throw ApiError(code,message);
String randomKey([int n=32]) {final r=Random.secure();return base64UrlEncode(List.generate(n,(_)=>r.nextInt(256))).replaceAll('=','');}
String digest(String value)=>sha256.convert(utf8.encode(value)).toString();
String passwordHash(String password,String salt) {
  final h=Hmac(sha256,utf8.encode(password));
  var u=h.convert([...utf8.encode(salt),0,0,0,1]).bytes;
  final out=List<int>.of(u);
  for(var i=1;i<600000;i++){u=h.convert(u).bytes;for(var j=0;j<out.length;j++){out[j]^=u[j];}}
  return base64UrlEncode(out);
}
bool equalSecret(String a,String b){if(a.length!=b.length)return false;var diff=0;for(var i=0;i<a.length;i++){diff|=a.codeUnitAt(i)^b.codeUnitAt(i);}return diff==0;}
String text(Data d,String key,{int max=300,bool required=true}) {
  final value=d[key];if(value==null&&!required)return '';if(value is! String)fail(400,'Invalid $key');
  final s=value.trim();if(s.length>max||(required&&s.isEmpty))fail(400,'Invalid $key');return s;
}
String iso()=>DateTime.now().toUtc().toIso8601String();
String image(Data d){final raw=text(d,'image_base64',max:2800000);try{final b=base64Decode(raw);if(b.length<8||b.length>2000000)fail(400,'Image must be below 2 MB');final jpeg=b[0]==255&&b[1]==216&&b[2]==255;final png=b[0]==137&&b[1]==80&&b[2]==78&&b[3]==71;if(!jpeg&&!png)fail(400,'Only JPEG and PNG are supported');return base64Encode(b);}on FormatException{fail(400,'Invalid image');}}
