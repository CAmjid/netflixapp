import 'package:get/get.dart';

class Changingcontroller extends GetxController{
  RxInt selectedindex=0.obs;
   
   void checkData(int index){
    selectedindex.value=index;
   }
  
}