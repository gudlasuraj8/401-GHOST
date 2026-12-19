import 'dart:convert';
import 'package:serverpod/serverpod.dart';

typedef Data = Map<String, dynamic>;

/// Only compile-time table identifiers can be interpolated into SQL.
class Store {
  Store(this.session, this.transaction);
  final Session session;
  final Transaction transaction;
  static const tables = {'user','session','complaint','waste_scan','transformation','exchange','event','points','redemption','impact','notification','volunteer','evidence','confirmation','history','group','adoption','authority','quest','rate_limit','poi'};
  String table(String t) {
    if (!tables.contains(t)) throw ArgumentError('Unknown table');
    return 'civic_$t';
  }
  Future<void> lock() async {
    await session.db.unsafeQuery('SELECT pg_advisory_xact_lock(78415301)', transaction: transaction);
  }
  Future<Data?> get(String t, String key) async {
    final r = await session.db.unsafeQuery('SELECT payload FROM ${table(t)} WHERE recordkey = @key', parameters: QueryParameters.named({'key':key}), transaction:transaction);
    return r.isEmpty ? null : Map<String,dynamic>.from(jsonDecode(r.first[0] as String) as Map);
  }
  Future<List<Data>> list(String t, {String? owner, int limit = 500}) async {
    final r = await session.db.unsafeQuery('SELECT payload FROM ${table(t)} ${owner == null ? '' : 'WHERE owner = @owner'} ORDER BY created DESC, recordkey LIMIT @lim', parameters: QueryParameters.named({if(owner!=null) 'owner':owner,'lim':limit}), transaction:transaction);
    return r.map((v)=>Map<String,dynamic>.from(jsonDecode(v[0] as String) as Map)).toList();
  }
  Future<void> put(String t, String key, String owner, Data data) async {
    await session.db.unsafeExecute('INSERT INTO ${table(t)} (recordkey, owner, payload, created) VALUES (@key,@owner,@payload,now()) ON CONFLICT (recordkey) DO UPDATE SET owner=EXCLUDED.owner,payload=EXCLUDED.payload', parameters:QueryParameters.named({'key':key,'owner':owner,'payload':jsonEncode(data)}), transaction:transaction);
  }
  Future<void> remove(String t,String key) async {
    await session.db.unsafeExecute('DELETE FROM ${table(t)} WHERE recordkey=@key', parameters:QueryParameters.named({'key':key}),transaction:transaction);
  }
}
