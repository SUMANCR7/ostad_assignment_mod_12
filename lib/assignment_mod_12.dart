import 'package:flutter/material.dart';

class Assignment_Mod_12 extends StatelessWidget {
  const Assignment_Mod_12({super.key});

  @override
  Widget build(BuildContext context) {

    TextEditingController mobileController = TextEditingController();

    TextEditingController passwordController = TextEditingController();

    final formKey = GlobalKey<FormState>();

    return Scaffold(

      //// App bar slot

      appBar: AppBar(
        backgroundColor: Colors.red[100],
        title: Text('Assignment_Mod_12',style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),
      centerTitle: true,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [


                ////    Register               Register

                Center(
                    child:
                    Text('Register',style: TextStyle(fontSize: 23,fontWeight: FontWeight.w800),)),
                SizedBox(height: 20,),


                ////   Mobile Number slot       Mobile Number slot

                Text('Enter your mobile number',style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
                SizedBox(height: 10,),
                TextFormField(
                  keyboardType: TextInputType.phone,
                  validator: (myValue){
                    if(myValue == null || myValue.isEmpty){
                      return 'Please enter mobile number';
                    }else if(myValue.length != 11){
                      return 'Please enter correct phone number';
                    }else{
                      return null;
                    }
                  },
                  controller: mobileController,
                  decoration: InputDecoration(
                    hintText: 'Mobile number',
                    suffixIcon: Icon(Icons.check_circle),

                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                      ),

                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(
                        color: Colors.grey,
                        width: 2,
                      )
                    )

                  ),
                ),

                SizedBox(height: 20,),



                //// Email Slot             Email Slot

                Text('Enter your email',style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
                SizedBox(height: 10,),
                TextFormField(

                  decoration: InputDecoration(
                    hintText: 'E-mail address',

                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16)
                      ),

                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(
                        color: Colors.grey,
                        width: 2,
                      )
                    )

                  ),
                ),
                SizedBox(height: 20,),




                //// Password Slot             Password Slot

                Text('Enter your password',style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
                SizedBox(height: 10,),
                TextFormField(
                  obscureText: true,
                  validator: (myValue){
                    if(myValue == null || myValue.isEmpty){
                      return 'Please enter password';
                    }else if(myValue.length < 6){
                      return 'password must be greater than 6 character';
                    }
                  },
                  controller: passwordController,
                  decoration: InputDecoration(
                    hintText: 'password',
                    suffixIcon: Icon(Icons.remove_red_eye),

                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16)
                    ),

                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(
                        color: Colors.grey,
                        width: 2,
                      )
                    )

                  ),
                ),
                SizedBox(height: 20,),



                //// Re-Password Slot                 Re-Password Slot

                Text('Re-Enter your password',style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
                SizedBox(height: 10,),
                TextFormField(
                  obscureText: true,

                  decoration: InputDecoration(
                    hintText: 'Re-password',
                    suffixIcon: Icon(Icons.remove_red_eye),

                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16)
                    ),

                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(
                        color: Colors.grey,
                        width: 2,
                      )
                    )

                  ),
                ),

                SizedBox(height: 30,),



                ////  Sign Up Button                   Sign Up Button

                SizedBox(
                  height: 55,
                  width: double.infinity,

                  child: ElevatedButton(

                      style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        )
                    ),

                      onPressed: (){
                        if(formKey.currentState!.validate());
                      }, child: Text('Sign Up',style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),)),
                ),
                SizedBox(height: 30,),



                //// Apply RichText              Apply RichText  (For Multiple type of Text)

                Center(
                  child: RichText(text: TextSpan(
                    text: 'Don\'t have an account?',style: TextStyle(fontSize: 18,color: Colors.black54),
                    children: [
                      TextSpan(
                        text: ' Sign in',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Colors.black)
                      )
                    ]
                  )),
                ),
                SizedBox(height: 15,),



                ////   or        or       or         or

                Center(child: Text('or',style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold,color: Colors.black54),)),

                SizedBox(height: 10,),



                ////  Outline Button       Continue   with    GOOGLE     slot

                SizedBox(
                  height: 60,
                  width: double.infinity,
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.black,
                      padding: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      side: BorderSide(color: Colors.grey),
                    ) ,

                      onPressed: (){},
                     child: Row(
                       mainAxisSize: MainAxisSize.min,
                       mainAxisAlignment: MainAxisAlignment.center,
                       children: [
                         Image.network('https://upload.wikimedia.org/wikipedia/commons/thumb/c/c1/Google_%22G%22_logo.svg/3840px-Google_%22G%22_logo.svg.png',height: 50,),
                         SizedBox(width: 10,),
                         Text('Continue with Google',style: TextStyle(fontSize: 16),)
                       ],
                     ),
                ),
                ),

                SizedBox(height: 30,),



                ////  Outline Button       Continue   with    Apple     slot

                SizedBox(
                  height: 60,
                  width: double.infinity,
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.black,
                      padding: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      side: BorderSide(color: Colors.grey),

                    ),
                      onPressed: (){},

                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.network('https://cdn-icons-png.flaticon.com/512/0/747.png',height: 50,),
                          SizedBox(width: 10,),
                          Text('Continue with Apple',style: TextStyle(fontSize: 16),)
                        ],

                      )
                  ),
                ),

                ////  ---------------0-------------0--------------0------------0---------------

              ],
            ),
          ),
        ),
      ),
      
    );
  }
}
