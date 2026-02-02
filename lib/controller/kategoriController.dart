import 'package:http/http.dart' as http;

class Barangcontroller {
  Future<String> fecthData() async {
    final response = await http.get(
      Uri.parse('https://10.2.20.23/api_toko_HMIF/getKategori.php'));
      if (response.statusCode == 200) {
        return response.body;
      } else {
        return "Data gagal diambil";
      }
  }
}