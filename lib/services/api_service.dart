import 'dart:convert';

import 'package:http/http.dart'
as http;

class ApiService{

Future getNews() async{

var response

=

await http.get(

Uri.parse(

'https://api.spaceflightnewsapi.net/v4/articles/?limit=20'

)

);

return jsonDecode(

response.body

);

}

}