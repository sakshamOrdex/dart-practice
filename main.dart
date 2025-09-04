// odd or even check
import "dart:io";
void main()
{
    stdout.write("Enter a number: ");
    String? num=stdin.readLineSync();
    int n = int.parse(num!) ;
    if(n%2==0){
        print("$n is even");
    }else{
        print("$n is odd");
    }
}

// multiplication table
import "dart:io";
void main(){
    String? num;
    stdout.write("Enter a number:");
    num=stdin.readLineSync();
    int n=int.parse(num!);
    for(int i=1;i<=10;i++){
        print("$n x $i = ${n*i}");
    }
}

// factorial code
import "dart:io";
void main()
{
    String? num;
    stdout.write("Enter a number:");
    num=stdin.readLineSync();
    int n=int.parse(num!);
    int mul=1;
    for(int i=1;i<=n;i++){
        mul*=i;
    }
    print("Factorial is $mul");
}

//calculator
import "dart:io";
void main()
{
    String? num1;
    String? num2;
    stdout.write("Enter first number:");
    num1=stdin.readLineSync();
    stdout.write("Enter second number:");
    num2=stdin.readLineSync();
    int n1=int.parse(num1!);
    int n2=int.parse(num2!);
    String? choice;
    stdout.write("Enter operation (+,-,*,/):");
    choice=stdin.readLineSync();
    switch(choice){
        case "+":
        print("$n1 + $n2 = ${n1+n2}");
        case "-":
        print("$n1 - $n2 = ${n1-n2}");
        case "*":
        print("$n1 * $n2 = ${n1*n2}");
        case "/":
        if(n2==0){
        print("Cannot devide by zero");
        }else{
            print("$n1 / $n2 = ${n1/n2}");
        }
        default:
        print("Sorry!");
    }
}

// fibonacci series
import "dart:io";
void main()
{
    String? num;
    stdout.write("Enter a number:");
    num=stdin.readLineSync();
    int n=int.parse(num!);
    int first=0;
    int second=1;
    stdout.write("$first,$second");
    for(int i=0;i<n;i++){
        int third=first+second;
        first=second;
        second=third;
        stdout.write(",$third");
    }
}

// digit sum
import"dart:io";
void main()
{
    stdout.write("Enter a number:");
    int n=int.parse(stdin.readLineSync()!);
    int sum=0;
    while(n>0){
        int last=n%10;
        sum+=last;
        n~/=10;
    }
    print(sum);
}

// grade calculator
import "dart:io";
void main()
{
    final s1 = Result();
    s1.getDetail();
    s1.printDetails();
    
}

class Result{
    String? name;
    double? m1;
    double? m2;
    double? m3;
    double? total;
    double? per;
    void getDetail()
    {
        stdout.write("Enter name:");
        this.name=stdin.readLineSync();
        stdout.write("Enter marks for subject1:");
        this.m1=double.parse(stdin.readLineSync()!);
        stdout.write("Enter marks for subject2:");
        this.m2=double.parse(stdin.readLineSync()!);
        stdout.write("Enter marks for subject3:");
        this.m3=double.parse(stdin.readLineSync()!);
        this.total=this.m1!+this.m2!+this.m3!;
        this.per=(this.total!/300)*100;
    }
    void printDetails()
    {
        print("Name : $name");
        print("Marks of first subject : $m1");
        print("Marks of second subject : $m2");
        print("Marks of third subject : $m3");
        print("Total : $total");
        print("Percentage : $per");
        if(per!>=90){
            print("A+");
        }else if(per!>=80){
            print("B");
        }else if(per!>=70){
            print("C");
        }else if(per!>=60){
            print("D");
        }else if(per!>=50){
            print("E");
        }else{
            print("F");
        }
    }
}

// Bank system
import "dart:io";
void main()
{
    final b = Bank();
    print("1. Account Details \n2. Credit Money \n3. Debit Money \n4. Exit to system");
    stdout.write("Enter the choice: ");
    int choice = int.parse(stdin.readLineSync()!);
    switch(choice)
    {
        case 1:
        b.getDetails();
        case 2:
        b.credit();
        case 3:
        b.debit();
        case 4:
        return;
        default:
        print("Invalid operation");
    }
}

class Bank{
    String name="XYZ";
    double balance = 49868.08;
    String type="Saving";
    int accNo=2301031800090;
    void getDetails()
    {
        print("Name : $name");
        print("Account Number : $accNo");
        print("Account type : $type");
        print("Total balance : $balance");
    }
    void credit()
    {
        stdout.write("Enter the amount of credit:");
        double amount=double.parse(stdin.readLineSync()!);
        balance+=amount;
        print("Total balance : $balance");
    }
    void debit()
    {
        stdout.write("Enter the amount of debit:");
        double amount=double.parse(stdin.readLineSync()!);
        balance-=amount;   
        print("Total balance : $balance");
    }
}

// async, await and future
import "dart:io";
void main() async{
    print("Welcome to the System");
    stdout.write("Enter your name:");
    String name = stdin.readLineSync()!;
    String n = await fetchData(name);
    print(n);
    print("System closing");
}

Future<String> fetchData(String v) async{
    await Future.delayed(Duration(seconds:2));
    return "Welcome $v";
}

import "dart:io";
void main() async
{
    stdout.write("Enter username:");
    String user=stdin.readLineSync()!;
    stdout.write("Enter password:");
    String pass=stdin.readLineSync()!;
    String wel=await login(user,pass);
    print(wel);
}

Future<String> login(String name, String ps) async
{
    if(name=="admin" && ps=="admin@1"){
        await Future.delayed(Duration(seconds:2));
        return "Welcome $name";
    }else{
        return "Incorrect";
    }
}
