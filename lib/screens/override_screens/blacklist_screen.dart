import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tellonumora_app/app_accents.dart';
import 'package:tellonumora_app/providers/protection_provider.dart';

class BlacklistScreen extends ConsumerStatefulWidget {
  const BlacklistScreen({super.key});

  @override
  ConsumerState<BlacklistScreen> createState() => _BlacklistScreenState();
}

class _BlacklistScreenState extends ConsumerState<BlacklistScreen> {
  late List<int> blacklistData;
  late List<Key> columnKeys;
  bool canSave = true;

  @override
  void initState(){
    super.initState();

    blacklistData = List<int>.of(ref.watch(protectionProvider).blacklists);
    columnKeys = List.generate(blacklistData.length, (e) => UniqueKey());
  }

  void addColumn(){
    setState(() {
      blacklistData.add(0);
      columnKeys.add(UniqueKey());
    });
  }

  void removeColumn(int id){
    setState(() {
      blacklistData.removeAt(id);
      columnKeys.removeAt(id);
    });
  }

  void setCanSave(bool status){
    setState(() {
      canSave = status;
    });
  }

  void save(){
    ref.read(protectionProvider.notifier).updateBlacklist(blacklistData);
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Blacklist',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: ListView(
        children: [
          Column(
            children: [
              Column(
                children: [
                  for(final (id, val) in blacklistData.indexed)
                    Padding(padding: EdgeInsetsGeometry.fromLTRB(20, 5, 20, 10),
                      key: columnKeys[id],
                      child: SizedBox(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Expanded(child: TextFormField(
                              keyboardType: TextInputType.number,
                              autovalidateMode: AutovalidateMode.always,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                                LengthLimitingTextInputFormatter(13),
                              ],
                              validator: (val){
                                return (val == null || val.isEmpty) ? "Cannot be empty" : null;
                              },
                              onChanged: (val) { 
                                if(val.isEmpty){
                                  setCanSave(false);
                                  return;
                                }

                                if(!canSave){
                                  setCanSave(true);
                                }

                                blacklistData[id] = int.parse(val); 
                              },
                              initialValue: val.toString(),
                              style: TextStyle(
                                backgroundColor: AppColors.hintTextColor
                              ),
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: AppColors.elementBackgroundColor,
                                border: OutlineInputBorder()
                              ),
                            )),
                            Row(mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.remove),
                                  onPressed: () async {
                                    removeColumn(id);
                                  }
                                )
                              ],
                            )
                          ],
                        ),
                      )
                    )
                ],
              ),
              Column(mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.add),
                        onPressed: () async {
                          addColumn();
                        }
                      ),
                      TextButton(
                        onPressed: canSave ? () => save() : null, 
                        style: TextButton.styleFrom(
                          backgroundColor: AppColors.buttonColor,
                          foregroundColor: AppColors.buttonSecondaryColor,
                          disabledBackgroundColor: AppColors.disabledButtonColor,
                          disabledForegroundColor: AppColors.buttonSecondaryColor,
                        ), 
                        child: Text("Save", style: TextStyle(
                          fontWeight: FontWeight.bold
                        ))
                      )
                    ],
                  )
                ],
              )
            ]
          ),
        ]
      ),
    );
  }
}