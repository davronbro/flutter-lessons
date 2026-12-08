// ==============================================
// LESSON 4 — HOMEWORK
// if, else, switch
// ==============================================

void main() {
  task1();
  task2();
  task3();
  task4();
  task5();
}

// ==============================================
// TASK 1 — Is the order accepted?
// ==============================================

/*
  GIVEN:  total    = 35000
          minOrder = 50000

  USE:    if / else
          ${ } for the math inside the text

  STEPS:  1. declare total and minOrder
          2. if total is at least minOrder -> print 'Order accepted'
          3. else -> print how much MORE they need to add

  OUTPUT: (1 line)

  Order rejected: add 15000 more

  THEN:   change total to 60000 and run again

  OUTPUT: Order accepted
*/

void task1() {
  int total = 35000;
  int minOrder = 50000;

  if (total >= minOrder){
    print('Order accepted');
  }else{
    print('You need to add ${minOrder-total} more');
  }

}

// ==============================================
// TASK 2 — Delivery fee
// ==============================================

/*
  GIVEN:  total = 70000

  RULES:  under 50000          -> fee 15000
          50000 to 99999       -> fee 10000
          100000 and above     -> fee 0

  USE:    if / else if / else
          int fee = 0;  then change it inside the branches

  STEPS:  1. declare total and fee
          2. pick the fee with if / else if / else
          3. print total, fee and total + fee

  OUTPUT: (1 line)

  Total: 70000, Fee: 10000, To pay: 80000

  THEN:   run it again with each of these totals:

     30000    ->  Total: 30000, Fee: 15000, To pay: 45000
     150000   ->  Total: 150000, Fee: 0, To pay: 150000
     50000    ->  Total: 50000, Fee: 10000, To pay: 60000
     100000   ->  Total: 100000, Fee: 0, To pay: 100000

  The last two are the EDGES. That's where bugs hide.
  If 50000 or 100000 gives the wrong fee, check < vs <=.
*/

void task2() {
  int total = 100000;
  int fee = 0;
  
  if (total < 50000){
    fee = 15000;
  }else if (total == 50000 || total <= 99999){
    fee = 10000;
  }else if(total >= 100000){
    fee = 0;
  }

  print('Total: $total, Fee: $fee, To pay: ${total+fee}');
}

/*
  GIVEN:  int hour       = 23
          bool isHoliday = false

  RULE:   The restaurant is OPEN only when ALL THREE are true at the same time:
            1. hour is 9 or more
            2. hour is less than 23
            3. it is NOT a holiday

          If even ONE of them is false -> the restaurant is CLOSED.

  USE:    if / else
          &&  !

  STEPS:  1. declare hour and isHoliday
          2. write the rule as ONE condition
          3. print 'Open' or 'Closed - opens at 9'

  TEST:   run it 3 times, changing only the values

    hour = 23,  isHoliday = false   ->   Closed - opens at 9
    hour = 14,  isHoliday = false   ->   Open
    hour = 14,  isHoliday = true    ->   Closed - opens at 9
*/

void task3() {

  double hour = 14;
  bool isHoliday = false;

  if (hour >= 9 && hour < 23 && !isHoliday){
    print('Open');
  }else{
    print('Closed: opens at 9');
  }

}

// ==============================================
// TASK 4 — Labels with ? :
// ==============================================

/*
  GIVEN:  int cartItems = 0
          int total     = 85000

  WHAT:   Make 2 short texts (labels) that an app would show on screen.
          Choose each text with ? :

    Label 1 — cartLabel
      cartItems is 0           ->  'Cart is empty'
      cartItems is NOT 0       ->  '3 items'   (the real number + ' items')

    Label 2 — feeLabel
      total is 100000 or more  ->  'Free delivery'
      total is less            ->  'Delivery: 15000'

  USE:    ? :  only, no if / else
          2 String variables, 2 print() calls
          shape reminder:  condition ? textIfTrue : textIfFalse   (Example 4)

  TEST:   run it 2 times, changing only the values

    cartItems = 0,  total = 85000    ->   Cart is empty
                                          Delivery: 15000

    cartItems = 3,  total = 120000   ->   3 items
                                          Free delivery
*/

void task4() {
  int total = 85000;
  int cartitems = 0;

  String label1 = cartitems == 0 ? 'Cart is empty' : '$cartitems itmes';
  
  String label2 = total >= 100000 ? 'Free delivery' : 'Delivery: 15000';

  print(label1);
  print(label2);

}

// ==============================================
// TASK 5 — Order status
// ==============================================

/*
  GIVEN:  String status = 'onTheWay'

  WHAT:   Print a message for the customer, based on the order status.

    status         message
    'accepted'     Restaurant accepted your order
    'cooking'      Your food is being prepared
    'onTheWay'     Courier is on the way
    'delivered'    Enjoy your meal!
    anything else  Unknown status

  USE:    switch, with a default

  TEST:   run it 3 times, changing only status

    'onTheWay'    ->   Courier is on the way
    'lost'        ->   Unknown status
    'Cooking'     ->   ?   (capital C)

  Last thing to do: Change status to 'Cooking' (capital C), run it, and add a // comment: what printed, and why.
*/

void task5() {

  String status = 'onTheWay';

  switch(status){
    case 'accepted':
    print('Restaurant accepted your order');
    case 'cooking':
    print('Your food is being prepared');
    case 'onTheWay':
    print('Courier is on the way');
    case 'delivered':
    print('Enjoy your meal!');
    default:
    print('Unknown status');
  }

 // Changed status for 'Cooking' and termient gave me - Unknown status due to I do not have this status on my list.

}
