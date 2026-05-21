class Validators {
  //SIGNUP VALIDATORS
  static  String? nameValidate(String? value){
    if(value == null || value.isEmpty){
      return "Please Enter name";
    }
    return null;
  }

    static String? genderValidate(String? value){
    if( value == null || value.isEmpty ){
      return "Please Enter gender";
    }
    return null;
  }

    static String? emailValidate(String? value){
    if( value == null  || value.isEmpty){
      return "Please Enter Email";
    }
    if(!value.contains('@')){
             return "Please enter valid email";
    }
    return null;
  }
    static String? mobileValidate(String? value){
    if( value == null || value.isEmpty){
      return "Please Enter mobile number";
    }
    if(value.length < 10){
          return "Mobile number must be 10 character";
    }
    if(value.length > 10){
          return "Please enter valid mobile number";
    }
    return null;
  }
    static String? addressValidate(String? value){
    if( value == null || value.isEmpty){
      return "Please Enter address";
    }
    return null;
  }
   static String? passwordValidate(String? value){
    if( value == null || value.isEmpty){
      return "Please Enter password";
    }
    if(value.length <= 7){
          return "password must be unique and lenght 7 required";
    }
    return null;
  }

 //LOGIN VALIDATORS
  
 static  String? emailloginValidate(String? value) {
    if (value == null || value.isEmpty) {
      return "Please Enter Email";
    }
    if (!value.contains('@')) {
      return "Enter valid email";
    }
    return null;
  }

 static  String? passwordloginValidate(String? value) {
    if (value == null || value.isEmpty) {
      return "Please Enter Password";
    }
    if (value.length < 6) {
      return "Minimum 6 characters required";
    }
    return null;
  }

 //CHNGE PASSWORD VALIDATORS 
  static  String? passwordValidateChangePass(String? value){
    if( value == null || value.isEmpty){
      return "Please Enter password";
    }
    if(value.length <= 7){
          return "password must be unique and lenght 7 required";
    }
    return null;
  }

 //UPDATE PROFILE VALIDATORS
  static  String? nameValidateUpdate(String? value){
    if(value == null || value.isEmpty){
      return "Please Enter name";
    }
    return null;
  }

   static   String? genderValidateUpdate(String? value){
    if( value == null || value.isEmpty ){
      return "Please Enter gender";
    }
    return null;
  }

  static   String? emailValidateUpdate(String? value){
    if( value == null  || value.isEmpty){
      return "Please Enter Email";
    }
    if(!value.contains('@')){
             return "Please enter valid email";
    }
    return null;
  }
  
  static   String? mobileValidateUpdate(String? value){
    if( value == null || value.isEmpty){
      return "Please Enter mobile number";
    }
    if(value.length < 10){
          return "Mobile number must be 10 character";
    }
    if(value.length > 10){
          return "Please enter valid mobile number";
    }
    return null;
  }
  
  
  static   String? addressValidateUpdate(String? value){
    if( value == null || value.isEmpty){
      return "Please Enter address";
    }
    return null;
  }
}