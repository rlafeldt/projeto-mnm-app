// import 'package:excel/excel.dart';
import 'package:gsheets/gsheets.dart';
import 'package:projeto_mnm/services/secret_credentials.dart';

class UserSheetsApi {
  static const _credentials = gSheetsCredentials;
  static const _spreadsheetid = '18qCT4q2uCRHgKrBXevKf43-6EKYOO0GnECZnaSO-jis';
  // static const _spreadsheetid = '1BcWwgaI5TADB6yyVP9DD7ZjpgHcYeXMKz0vwbS95kIs';
  // static const _spreadsheetid = '12RwjIS5J19qnzf5qLDZI675N352hzj4vrAC7WWXsMvM';
  static Worksheet? _userSheet;
  static final _gsheets = GSheets(_credentials);

  static Future init() async {
    final spreadsheet = await _gsheets.spreadsheet(_spreadsheetid);
    _userSheet = await _getWorkSheet(spreadsheet, title: "Overview");
  }

  static Future<Worksheet> _getWorkSheet(
    Spreadsheet spreadsheet, {
    required String title,
  }) async {
    // print("Created");
    return spreadsheet.worksheetByTitle(title)!;
    // try {
    //   return await spreadsheet.addWorksheet(title);
    // } catch (e) {
    //   return spreadsheet.worksheetByTitle(title)!;
    // }
  }

  static Future<String?> getById(String id) async {
    if (_userSheet == null) return null;
    final json =
        await _userSheet!.values.valueByKeys(rowKey: id, columnKey: "Idas");
    // final celltest = await _userSheet!.cells.cell(row: 2, column: 2);
    return json;
  }
}
