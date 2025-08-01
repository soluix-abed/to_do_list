
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:to_do_list/app/components/scaffold.dart';
import 'package:to_do_list/app/extensions/context_extensions.dart';
import 'package:to_do_list/app/pages/general/landing_page_state.dart';
import 'package:to_do_list/core/routing.dart';
import 'package:to_do_list/core/src/bloc/general/app_bloc.dart';

import '../../repositories/app_settings.dart';

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {

  void visitHome(){
    Navigator.of(context).pushNamed(AppRoutes.home);
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
            (_) {
          // const fiTracker = UsernameTracker();
          context.read<AppBloc>().add(AppEvent.getUsernameFromSharedPref());
        }
    );
  }
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => LandingPageState(),
      child: BlocListener<AppBloc,AppState>(
        listenWhen: (prev,curr) => curr.username != null,
        listener: (context, state) {
          visitHome();
        },
        child: Builder(
            builder:(context){
              final bloc = context.read<AppBloc>();
              final state = context.read<LandingPageState>();
              return ToDoScaffold(
                appBar: Padding(
                  padding: EdgeInsets.symmetric(vertical: 24.0.w),
                  child: Text(
                    "My ToDo App",
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      // color: Colors.black,
                    ),
                  ),
                ),
                body: Column(
                  mainAxisSize: MainAxisSize.min, // avoids full screen height
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const RSizedBox(height: 60.0,),
                    Form(
                      key: state.inputUsernameKey,
                      child: TextFormField(
                        validator: (value){
                          if(value == null || value.isEmpty){
                            return 'please input username';
                          }
                        },
                        controller: state.usernameController,
                        decoration: const InputDecoration(labelText: "input username"),
                        onChanged: (_){
                          state.inputUsernameKey.currentState?.validate();
                        },
                      ),
                    ),
                    const RSizedBox(height: 16.0,),
                    ElevatedButton(onPressed: (){
                      final formState = state.inputUsernameKey.currentState;
                      if(formState !=  null && formState.validate()){
                        final username = state.usernameController.text;
                        bloc.add(AppEvent.setUsernameToSharedPref(username: username));
                      }
                    },
                        child: const Text("Ok")
                    )
                    //submit here with bloc with elevatedbutton
                  ],
                ),
              );
            }
        ),
      ),
    );
  }
}

