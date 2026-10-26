//Nature of a method is a method that named,reusable block of code that performs one task. 
//It can take parameters and either do something like return type void or return a value. 
//A returning method must use the return statement,and the returned value must match the declared type.
//Returns the avergae of two numbers
float average(float a, float b) {
  float result = (a + b) / 2;
  return result;
}

void setup() {
  float avg = average(10, 20);
  println(avg); //prints 15.0
}

//float = before the name is the return type
//average = is the method name
//{float a, float b) = are the parameters
//return result;sends the value back to wherever the method was called.
