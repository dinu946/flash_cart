import 'package:flutter/material.dart';


class InputFild extends StatelessWidget {
  //const InputFild({super.key});

  @override


  final String hintText;
  final Color? focus;
  final Color? normal;
  final Icon? prefix;
  final Icon? sufix;
  final TextEditingController controller;


  const InputFild({
    super.key,
    required this.hintText, this.focus, this.normal, required this.controller ,this.prefix,this.sufix });

  Widget build(BuildContext context) {
    return Scaffold(
        body: TextFormField(
          textAlignVertical: TextAlignVertical.center,
          cursorColor: Colors.black45,
          controller: controller,
          decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(vertical: 20,horizontal: 12),
              hintText: hintText,
              hintStyle: TextStyle(color: Color(0xff676767),fontFamily: "Montserrat",fontWeight: FontWeight.w500,fontSize: 14),
              prefixIcon: Padding(
                padding: const EdgeInsets.only(left: 20,top: 10),
                child: prefix,
              ),
              suffixIcon: Padding(
                padding: const EdgeInsets.only(top: 13,right: 20),
                child: sufix,
              ),
              fillColor: Color(0xffF3F3F3),
              filled: true,

              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Color(0xffA8A8A9),width: 2),
                borderRadius: BorderRadius.circular(12),


              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Color(0xffA8A8A9),width: 2),

                borderRadius: BorderRadius.circular(12),
              )


          ),
        )

    );
  }
}
