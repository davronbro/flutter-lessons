// ==============================================
// LESSON 4 — if, else, switch
// ==============================================

/* WHAT IS A BRANCH?

  Until now, every line ran, top to bottom.
  A branch lets the program CHOOSE which lines run.

      if (total >= 50000) {
      ^   ^^^^^^^^^^^^^^
      |   condition — a question with a true / false answer
      keyword

        print('Accepted');     <- runs ONLY if the answer is true
      }

  The condition is a question from Lesson 3: >= == && || !
*/

/* HOW MANY?

  3 tools. You need all 3.

    if / else if / else   2 or more paths            -> Examples 1, 2, 3
    ? :  (ternary)        a one-line if/else         -> Example 4
    switch                match one exact value      -> Example 5

  LATER (Lesson 13+): switch expressions with =>  — a shorter switch.
*/

/* GOAL FOR TODAY
  1. Run code only when a condition is true          -> Example 1
  2. Choose between 3 or more paths                  -> Example 2
  3. Use && || ! inside an if                        -> Example 3
  4. Write a one-line if with ? :                    -> Example 4
  5. Match exact values with switch                  -> Example 5
*/

// ------------------------------
// PREDICT FIRST — guess on paper, answers at the bottom
// ------------------------------

/*
  A)
  int total = 100000;
  if (total > 100000) {
    print('A');
  } else {
    print('B');
  } - I think answer will be B

  B)
  int total = 120000;
  if (total >= 50000) {
    print('Small fee');
  } else if (total >= 100000) {
    print('Free');
  } - I think answer will be Free
*/

// ------------------------------
// EXAMPLES
// ------------------------------

void main() {
  example1();
  example2();
  example3();
  example4();
  example5();
}

// ==============================================
// Example 1 — if / else: two paths
// ==============================================

void example1() {
  int total = 85000;
  int minOrder = 50000;

  if (total >= minOrder) {
    print('Order accepted');           // runs — 85000 >= 50000 is true
  } else {
    print('Add more to your cart');    // skipped
  }
}

/* KEY POINTS
  if (true)   -> the first block runs
  if (false)  -> the else block runs
  Only ONE of them ever runs. Never both.

  else is optional. Without it, nothing happens when false.
*/

/* WATCH OUT
  if (total = 50000)
  -> ERROR. One = PUTS a value in; it doesn't ask a question.
     The condition must be a bool. Use ==.
     (Try it, and write your terminal's exact words here.)
*/

// ==============================================
// Example 2 — else if: three or more paths
// ==============================================

void example2() {
  int total = 85000;
  int fee = 0;

  if (total < 50000) {
    fee = 15000;                 // small order
  } else if (total < 100000) {
    fee = 10000;                 // medium order   <- this one runs
  } else {
    fee = 0;                     // big order — free delivery
  }

  print('Fee: $fee');            // Fee: 10000
}

/* KEY POINTS
  Dart checks from TOP to BOTTOM.
  The FIRST true one runs. Everything after it is skipped.

  So ORDER MATTERS:
    total = 85000
    < 50000 ?    no   -> keep going
    < 100000 ?   yes  -> run this, STOP

  else at the end = "none of the above".

  WHY int fee = 0; is written BEFORE the if:
    A variable made INSIDE { } disappears when the } closes.
    Make it before the if -> you can still use it after the if.
*/

/* WATCH OUT
  if (total < 50000) {
    int fee = 15000;     // made inside { }
  }
  print(fee);            // ERROR: Undefined name 'fee'
  -> fee only lived inside those { }. Declare it BEFORE the if.
     (Try it, and write your terminal's exact words here.)

  Wrong order = wrong answer, and NO error.

    if (total >= 50000) {        // 120000 stops HERE
      fee = 10000;
    } else if (total >= 100000) { // never reached
      fee = 0;
    }

  Dart won't warn you. Always test with a value from EACH path.
*/

// ==============================================
// Example 3 — Combining conditions with && || !
// ==============================================

void example3() {
  int total = 120000;
  bool isNewCustomer = false;
  bool isRaining = false;              // dry day

  if (total >= 100000 || isNewCustomer) {
    print('Free delivery');            // runs — total is big enough
  }

  if (!isRaining && total >= 50000) {
    print('Express available');        // runs — not raining, total is big enough
  } else {
    print('Normal delivery only');     // skipped
  }

  // TRY: change isRaining to true and run again
  //      -> Normal delivery only
}

/* KEY POINTS
  Anything from Lesson 3 that gives a bool can go inside ( ).

  How Dart reads it:
    !isRaining && total >= 50000
    !false     && 120000 >= 50000
    true       && true
    = true     -> Express available

  An if can go INSIDE another if (nested):

    if (total >= 50000) {                 // first question
      if (total >= 100000) {              // only asked if the first was true
        print('Accepted, free delivery');
      } else {
        print('Accepted, paid delivery');
      }
    } else {
      print('Order too small');
    }

  Keep it to 2 levels. Deeper than that is hard to read.
*/

/* WATCH OUT
  When you set isRaining = true, VS Code underlines the line: "Dead code".
  That's a hint, not an error (same as Lesson 3).
  Dart sees isRaining never changes, so one path can never run.
*/

// ==============================================
// Example 4 — ? :  a one-line if/else
// ==============================================

void example4() {
  int total = 85000;

  // long way
  String label1;                   // no value yet — it gets one below
  if (total >= 100000) {
    label1 = 'Free delivery';
  } else {
    label1 = 'Delivery: 15000';
  }

  // short way — same result
  String label2 = total >= 100000 ? 'Free delivery' : 'Delivery: 15000';

  print('Long way: $label1');    // Long way: Delivery: 15000
  print('Short way: $label2');   // Short way: Delivery: 15000
}

/* KEY POINTS
      condition  ?  value if true  :  value if false

  Use it to CHOOSE A VALUE. Use if/else to RUN CODE.

  String label1;  with no value is allowed — IF every path gives it one.
  Remove the else, and Dart refuses: label1 might never get a value.

  In Flutter you will see this everywhere:
    isLoading ? Spinner() : FoodList()
*/

// ==============================================
// Example 5 — switch: match one exact value
// ==============================================

void example5() {
  String status = 'cooking';

  switch (status) {
    case 'accepted':
      print('Restaurant accepted your order');
    case 'cooking':
      print('Your food is being prepared');     // runs
    case 'onTheWay':
      print('Courier is on the way');
    case 'delivered':
      print('Enjoy your meal!');
    default:
      print('Unknown status');
  }
}

/* KEY POINTS
  switch compares ONE value against exact matches.
  default = "none of the above", like else.

  Use switch when:   one value, many exact options (status, day, role)
  Use if/else when:  ranges or mixed conditions (>= 50000, && ||)

  Two values, same answer — stack the cases:

    case 'cooking':
    case 'packing':
      print('Your food is being prepared');   // runs for BOTH

  You may see break; after each case in older code.
  Since Dart 3 it's not needed. Your Dart is 3.13 — leave it out.
*/

// ==============================================
// PREDICTION ANSWERS
// ==============================================

/*
  A) B
     100000 > 100000 is false. Equal is not bigger. You needed >=.

  B) Small fee
     120000 >= 50000 is true, so the first branch runs and Dart STOPS.
     The Free branch is never checked. Order matters — Example 2.
*/
