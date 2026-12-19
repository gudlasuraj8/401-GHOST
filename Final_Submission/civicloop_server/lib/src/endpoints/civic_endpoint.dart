import 'dart:convert';
import 'package:serverpod/serverpod.dart';
import '../civic/store.dart';
import '../civic/security.dart';
import '../civic/ai.dart';

class CivicEndpoint extends Endpoint {
  Future<String> request(Session session, String action, String payload, String? token) async {
    try {
      final d=Map<String,dynamic>.from(jsonDecode(payload) as Map);
      final result=await session.db.transaction((tx) async {
        final s=Store(session,tx); await s.lock();
        return _dispatch(session,s,action,d,token);
      });
      return jsonEncode({'ok':true,'data':result});
    } on ApiError catch(e) {return jsonEncode({'ok':false,'status':e.code,'error':e.message});}
    on FormatException {return jsonEncode({'ok':false,'status':400,'error':'Invalid JSON'});}
  }
  Data _publicUser(Data u)=>Map.of(u)..remove('hash')..remove('salt');
  Future<dynamic> _dispatch(Session session,Store s,String a,Data d,String? token) async {
    if(a=='health')return {'status':'ok'};
    if(a=='register'||a=='login') {
      final email=text(d,'email').toLowerCase(); final pw=text(d,'password',max:128);
      final key=digest(email); var u=await s.get('user',key);
      if(a=='register') {
        if(u!=null)fail(409,'Account exists'); if(pw.length<8||!email.contains('@'))fail(400,'Invalid credentials');
        final salt=randomKey(); u={'id':key,'email':email,'name':text(d,'name'),'city':text(d,'city',required:false),'neighbourhood':text(d,'neighbourhood',required:false),'category':text(d,'category',required:false),'bio':text(d,'bio',required:false),'role':'citizen','points':0,'xp':0,'rank':0,'salt':salt,'hash':passwordHash(pw,salt)};
        await s.put('user',key,key,u);
      } else {if(u==null||!equalSecret(u['hash'] as String,passwordHash(pw,u['salt'] as String)))fail(401,'Invalid credentials');}
      final t=randomKey(); await s.put('session',digest(t),key,{'owner':key,'expires':DateTime.now().toUtc().add(const Duration(days:7)).toIso8601String()});
      return {'access_token':t,'user':_publicUser(u!)};
    }
    final auth=token==null?null:await s.get('session',digest(token));
    if(auth==null||DateTime.parse(auth['expires'] as String).isBefore(DateTime.now()))fail(401,'Sign in required');
    final uid=auth['owner'] as String; final u=(await s.get('user',uid))!; final admin=u['role']=='admin';
    if(a=='logout'){await s.remove('session',digest(token!));return true;}
    if(a=='me')return _publicUser(u);
    if(a=='profile'){for(final k in ['name','city','neighbourhood','category','bio']){if(d.containsKey(k))u[k]=text(d,k,required:false);}await s.put('user',uid,uid,u);return _publicUser(u);}
    if(a=='identify')return CivicAi.identify(session,d);
    if(a=='transformIdeas')return CivicAi.transform(session,text(d,'type'));
    if(a=='scan'){final r=await CivicAi.scan(session,d);final id=randomKey(16);await s.put('waste_scan',id,uid,{...r,'id':id,'created':iso()});return r;}
    if(a=='report'){
      final lat=d['lat'],lng=d['lng'];if(lat is! num||lng is! num||lat.abs()>90||lng.abs()>180)fail(400,'Invalid coordinates');
      final id=randomKey(16);final c={'id':id,'owner':uid,'category':text(d,'category'),'description':text(d,'description',max:4000),'lat':lat,'lng':lng,'neighbourhood':text(d,'neighbourhood',required:false),'reporter':u['name'],'severity':'medium','status':'reported','reported_at':iso()};
      await s.put('complaint',id,uid,c);if(d['image_base64']!=null)await s.put('evidence',randomKey(16),uid,{'complaint':id,'phase':'before','image_base64':image(d)});await _history(s,id,uid,'reported');return {...c,'mine':true};
    }
    if(a=='complaints')return (await s.list('complaint')).map((c)=>{...c,'mine':c['owner']==uid}).toList();
    if(a=='leaderboard'){final users=(await s.list('user')).where((v)=>d['neighbourhood']==null||v['neighbourhood']==d['neighbourhood']).toList();users.sort((a,b)=>(b['points'] as int).compareTo(a['points'] as int));return [for(var i=0;i<users.length;i++){'rank':i+1,'name':users[i]['name'],'points':users[i]['points'],'neighbourhood':users[i]['neighbourhood']}];}
    if(a=='impact')return {'reports':(await s.list('complaint',owner:uid)).length,'scans':(await s.list('waste_scan',owner:uid)).length,'events':(await s.list('event',owner:uid)).length,'verified':(await s.list('confirmation',owner:uid)).length,'co2':0,'waste':0,'trees':0};
    if(a=='rewards')return rewards;
    if(a=='badges')return [{'id':'first','name':'Civic contributor','icon':'star','earned':(u['points'] as int)>0,'description':'Earn verified points'}];
    if(a=='redeem'){final id=text(d,'id');final r=rewards.where((v)=>v['id']==id);if(r.isEmpty)fail(404,'Reward not found');final cost=r.first['points'] as int;final key='$uid:$id';if(await s.get('redemption',key)!=null)fail(409,'Already redeemed');if((u['points'] as int)<cost)fail(409,'Insufficient points');u['points']=(u['points'] as int)-cost;await s.put('user',uid,uid,u);await s.put('redemption',key,uid,{'id':id,'cost':cost,'created':iso(),'simulated':true});return true;}
    const ownLists={'notifications':'notification','wallet':'points','redemptions':'redemption','myScans':'waste_scan'};
    if(ownLists.containsKey(a))return s.list(ownLists[a]!,owner:uid);
    const publicLists={'exchanges':'exchange','events':'event','groups':'group','quests':'quest','places':'poi'};
    if(publicLists.containsKey(a))return s.list(publicLists[a]!);
    const creates={'createExchange':'exchange','createEvent':'event','createGroup':'group','saveTransformation':'transformation'};
    if(creates.containsKey(a)){final id=randomKey(16);final r={'id':id,'owner':uid,'title':text(d,'title'),'description':text(d,'description',max:4000),'created':iso(),'status':'pending'};await s.put(creates[a]!,id,uid,r);return r;}
    final id=text(d,'id');final c=await s.get('complaint',id);if(c==null)fail(404,'Complaint not found');
    if(a=='history')return (await s.list('history')).where((v)=>v['complaint']==id).toList();
    if(a=='volunteer'){await s.put('volunteer','$id:$uid',uid,{'complaint':id,'user':uid,'created':iso()});await _history(s,id,uid,a);return true;}
    if(a=='adopt'){final g=text(d,'group');final group=await s.get('group',g);if(group==null||group['owner']!=uid)fail(403,'Group owner required');await s.put('adoption','$id:$g',uid,{'complaint':id,'group':g});await _history(s,id,uid,a);return true;}
    if(a=='evidence'){if(!admin&&c['owner']!=uid&&await s.get('volunteer','$id:$uid')==null)fail(403,'Not a contributor');final phase=text(d,'phase');if(!['before','after'].contains(phase))fail(400,'Invalid phase');await s.put('evidence',randomKey(16),uid,{'complaint':id,'phase':phase,'image_base64':image(d)});return true;}
    if(a=='confirm'){if(c['owner']==uid||u['neighbourhood']!=c['neighbourhood']||c['status']!='resolved')fail(403,'Independent neighbourhood confirmation required');await s.put('confirmation','$id:$uid',uid,{'complaint':id,'user':uid,'created':iso()});return true;}
    if(a=='status'){
      if(!admin)fail(403,'Administrator required');final next=text(d,'status').toLowerCase();final current=c['status'];const transitions={'reported':['verified'],'verified':['assigned'],'assigned':['in progress'],'in progress':['resolved'],'resolved':['reported']};if(!(transitions[current]?.contains(next)??false))fail(409,'Invalid transition');
      if(next=='assigned'){c['assignee']=text(d,'assignee');}if(next=='resolved'){final evidence=await s.list('evidence');if(!evidence.any((v)=>v['complaint']==id&&v['phase']=='after'))fail(409,'After evidence required');final volunteers=await s.list('volunteer');for(final v in volunteers.where((v)=>v['complaint']==id)){await _award(s,v['user'] as String,id,50);}}
      c['status']=next;await s.put('complaint',id,c['owner'] as String,c);await _history(s,id,uid,next);await s.put('notification',randomKey(16),c['owner'] as String,{'complaint':id,'message':'Status: $next','created':iso()});return c;
    }
    fail(404,'Unknown action');
  }
  static const rewards=[{'id':'demo-voucher','title':'Demo voucher','points':100,'description':'Simulated reward; no monetary value','earned':false}];
  Future<void> _history(Store s,String id,String uid,String action)=>s.put('history',randomKey(16),uid,{'complaint':id,'actor':uid,'action':action,'created':iso()});
  Future<void> _award(Store s,String uid,String id,int points) async {final key='$uid:$id:resolution';if(await s.get('points',key)!=null)return;final u=(await s.get('user',uid))!;u['points']=(u['points'] as int)+points;u['xp']=(u['xp'] as int)+points;await s.put('user',uid,uid,u);await s.put('points',key,uid,{'points':points,'reason':'Verified resolution','complaint':id,'created':iso()});}
}

