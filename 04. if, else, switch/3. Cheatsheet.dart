// ==============================================
// LESSON 4 — CHEATSHEET
// if, else, switch
// ==============================================

// ----------------------------------------------
// 1. THE 3 TOOLS
// ----------------------------------------------

//  if / else if / else   2 or more paths
//  ? :                   choose a VALUE in one line
//  switch                one value vs exact matches

// ----------------------------------------------
// 2. if / else
// ----------------------------------------------

//  if (total >= 50000) {
//    print('Accepted');
//  } else {
//    print('Rejected');
//  }
//
//  The ( ) must hold a bool.
//  Only ONE block runs. else is optional.

// ----------------------------------------------
// 3. else if
// ----------------------------------------------

//  if (total < 50000) {
//    fee = 15000;
//  } else if (total < 100000) {
//    fee = 10000;
//  } else {
//    fee = 0;
//  }
//
//  Checked TOP to BOTTOM. First true one wins, the rest are skipped.
//  ORDER MATTERS.

// ----------------------------------------------
// 4. CONDITIONS FROM LESSON 3
// ----------------------------------------------

//  if (total >= 100000 || isNewCustomer)    OR
//  if (!isRaining && total >= 50000)        NOT + AND
//  if (status == 'cooking')                 exact text match

// ----------------------------------------------
// 5. ? :  (ternary)
// ----------------------------------------------

//  condition ? valueIfTrue : valueIfFalse
//
//  String label = total >= 100000 ? 'Free' : 'Paid';
//
//  Choosing a VALUE      -> ? :
//  Running several lines -> if / else
//
//  Flutter:  isLoading ? Spinner() : FoodList()

// ----------------------------------------------
// 6. switch
// ----------------------------------------------

//  switch (status) {
//    case 'cooking':
//      print('Preparing');
//    case 'delivered':
//      print('Enjoy!');
//    default:
//      print('Unknown');
//  }
//
//  default = none of the above.
//  No break needed since Dart 3. Older code has it.

// ----------------------------------------------
// 7. WHICH ONE?
// ----------------------------------------------

//  Ranges (>= 50000, < 100000)        -> if / else if
//  Mixed conditions (&& || !)         -> if / else
//  One value, exact options           -> switch
//  Pick one of two VALUES             -> ? :

// ----------------------------------------------
// 8. TEST THE EDGES
// ----------------------------------------------

//  Rule: under 50000 -> 15000 fee
//  Test:  49999  50000  50001
//
//  < 50000    50000 is NOT included
//  <= 50000   50000 IS included
//
//  Most if-bugs live exactly on the edge.

// ----------------------------------------------
// 9. ERRORS
// ----------------------------------------------

//  if (total = 50000)
//    -> ERROR: the condition must be a bool. Use ==.
//       (write your terminal's exact words here)
//
//  Wrong else-if order
//    -> NO error. Just the wrong answer. Only testing catches it.

// ----------------------------------------------
// 10. GOTCHAS
// ----------------------------------------------

//  100000 > 100000         false   equal is not bigger
//  case 'Cooking'          does NOT match 'cooking'   capitals count
//  if without { }          works for ONE line only — always use { }
//  forgetting default      no error, just silence when nothing matches
//  "Dead code" underline   a hint, not an error — a fixed true/false
//                          means one path can never run
//  String label;           allowed with no value IF every if/else path gives it one
//  variable made inside { }  disappears at } — declare it BEFORE the if
//  if inside if            fine — keep it to 2 levels
//  case 'a': case 'b':     stacked cases share one answer
