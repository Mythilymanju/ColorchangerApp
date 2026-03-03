import 'dart:io';
void main(){
  print("Enter a number:");
  int number=int.parse(stdin.readLineSync()!);
    int OriginalNumber=number;
    int sum=0;
    int digit=number.toString().length;
  
  while(number>0){
    int digit=number%10;
    sum+=(digit*digit*digit);
    number~/=10;

  }
  if(sum==OriginalNumber){
    print("$OriginalNumber is an armstrong number");
  }else{
    print("$OriginalNumber is not an armstrong number");
  }
}