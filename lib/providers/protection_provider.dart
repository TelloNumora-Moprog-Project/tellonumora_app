import 'dart:async';
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final prefsProvider = FutureProvider<SharedPreferencesWithCache>(
  (ref) => SharedPreferencesWithCache.create(cacheOptions: const SharedPreferencesWithCacheOptions())
);

class ProtectionSettings {
  final bool isCallProtection;
  final bool isMsgProtection;
  List<int> blacklists;

  ProtectionSettings({
    required this.isCallProtection, required this.isMsgProtection, required this.blacklists
  });

  int getProtectionLevel(){
    int protectionLevel = 1;

    if(isMsgProtection)protectionLevel++;
    if(isCallProtection)protectionLevel++;

    return protectionLevel;
  }

  bool getCurrent(String id){
    switch(id){
      case "call_protection": return isCallProtection;
      case "msg_protection": return isMsgProtection;
      default: return false;
    }
  }
}

class ProtectionStatusNotifier extends Notifier<ProtectionSettings> {
  @override
  ProtectionSettings build() {
    ref.watch(prefsProvider.future).then((prefs){
      state = ProtectionSettings(
        isCallProtection: prefs.getBool('call_protection') ?? false, 
        isMsgProtection: prefs.getBool('msg_protection') ?? false,
        blacklists: List<int>.from(jsonDecode(prefs.getString('blacklists') ?? '[]') ?? [])
      );
    });

    return ProtectionSettings(
      isCallProtection: false, 
      isMsgProtection: false,
      blacklists: []
    );
  }

  Future<void> toggleCallProtection() async {
    final current = !state.isCallProtection;

    state = ProtectionSettings(
      isCallProtection: current, isMsgProtection: state.isMsgProtection, blacklists: state.blacklists
    );

    final prefs = await ref.read(prefsProvider.future);
    await prefs.setBool('call_protection', current);
  }

  Future<void> toggleMsgProtection() async {
    final current = !state.isMsgProtection;

    state = ProtectionSettings(
      isCallProtection: state.isCallProtection, isMsgProtection: current, blacklists: state.blacklists
    );

    final prefs = await ref.read(prefsProvider.future);
    await prefs.setBool('msg_protection', current);
  }

  void toggleById(String id){
    switch(id){
      case "call_protection": toggleCallProtection();
      case "msg_protection": toggleMsgProtection();
      default: null;
    }
  }

  Future<void> updateBlacklist(List<int> blacklists) async {
    state = ProtectionSettings(
      isCallProtection: state.isCallProtection, 
      isMsgProtection: state.isMsgProtection, 
      blacklists: blacklists
    );

    final prefs = await ref.read(prefsProvider.future);
    await prefs.setString('blacklists', jsonEncode(blacklists));
  }
}

final protectionProvider = NotifierProvider<ProtectionStatusNotifier, ProtectionSettings>(
  ProtectionStatusNotifier.new
);