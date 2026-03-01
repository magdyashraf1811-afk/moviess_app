import 'package:flutter/material.dart';

class ResetPassword extends StatefulWidget {
  const ResetPassword({super.key});

  @override
  State<ResetPassword> createState() => _ResetPasswordState();
}

class _ResetPasswordState extends State<ResetPassword> {
  final TextEditingController
  emailController=TextEditingController();
  String? errorText ;
  @override
  void dispose(){
    emailController.dispose() ;
        super.dispose() ;
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff121312),
      appBar: AppBar(
        backgroundColor: Color(0xff121312),
        title: Text('Forget Password' ,
          style: TextStyle(color: Color(0xfff6bd00),
              fontWeight:FontWeight.w400 ,
              fontSize: 15
          ) ,


        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            Image.asset('assets/images/Forgot password-bro 1.png') ,
            TextFormField(
              controller: emailController,
              style: TextStyle(
                color: Color(0xffffffff)
              ),
              decoration: InputDecoration(
                errorText: errorText,
                filled: true,
                fillColor: Color(0xff282A28),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15) ,
                    borderSide: BorderSide(width: 1,color: Color(0xff282A28))
                ) ,
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(width: 1,color: Color(0xff282A28)),

                ) ,
                errorBorder: OutlineInputBorder(
                  borderSide: BorderSide(width: 1,color: Color(0xffee403d)),
                  borderRadius: BorderRadius.circular(15) ,
                ),
                suffixIcon:
                Icon(Icons.email,

                  color: Color(0xffffffff),),
                hintText: "Email",
                hintStyle: TextStyle(
                    fontSize: 16,
                    fontWeight:FontWeight.w400,
                    color: Color(0xffffffff)
                ),

              ),
            ),
            SizedBox(height: 20,) ,
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(onPressed: (){
                setState(() {
                  if(emailController.text.isEmpty){
                    errorText='Email is required' ;
                  }
                  else{
                    errorText=null;
                    emailController.clear() ;
                  }

                });

              },

                  style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 15),

                      backgroundColor: Color(0xfff8bd00),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(15)
                      )
                  ) ,
                  child:Text('Verify Email',style: TextStyle(
                    color: Color(0xff121312) ,
                    fontSize: 16,
                    fontWeight:FontWeight.w400 ,
                  ),
                  )
              ),
            )

          ],
        ),
      ),
    );
  }
}
