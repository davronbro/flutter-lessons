// ==============================================
// LESSON 5 — CHEATSHEET
// Loops
// ==============================================

// ----------------------------------------------
// 1. THE TOOLS
// ----------------------------------------------

//  for          you KNOW how many times
//  while        you know the GOAL, not the count
//  do-while     like while, but runs at least once   (rare)
//  break        stop the loop now
//  continue     skip this round, go to the next
//
//  Lesson 6:  for-in   ->  for (var dish in menu) { ... }

// ----------------------------------------------
// 2. for
// ----------------------------------------------

//  for (int i = 1; i <= 5; i++) {
//    print('Order #$i');
//  }
//
//  START    int i = 1     runs once
//  CHECK    i <= 5        asked BEFORE every round
//  STEP     i++           runs AFTER every round
//
//  Count up:     int i = 1;  i <= 5;  i++
//  Count down:   int i = 5;  i >= 1;  i--
//  Step by 3:    int i = 1;  i <= 10; i += 3     ->  1 4 7 10

// ----------------------------------------------
// 3. < vs <=
// ----------------------------------------------

//  i = 0;  i < 3      ->  0 1 2       (3 rounds, stops BEFORE 3)
//  i = 1;  i <= 3     ->  1 2 3       (3 rounds, includes 3)

// ----------------------------------------------
// 4. RUNNING TOTAL
// ----------------------------------------------

//  int total = 0;                   // BEFORE the loop
//  for (int i = 1; i <= 3; i++) {
//    total += 45000;                // INSIDE the loop
//  }
//  print('Total: $total');          // AFTER the loop  -> 135000

// ----------------------------------------------
// 5. while
// ----------------------------------------------

//  while (total < 100000) {
//    total += 35000;                // MUST move toward false
//    items++;
//  }
//
//  Checks BEFORE every round. Can run 0 times.

// ----------------------------------------------
// 6. do-while
// ----------------------------------------------

//  do {
//    attempt++;
//  } while (attempt < 3);           // note the ; at the end
//
//  Runs FIRST, checks after. Always at least 1 time.

// ----------------------------------------------
// 7. break and continue
// ----------------------------------------------

//  for (int order = 1; order <= 8; order++) {
//    if (order == 3) continue;      // skip 3, go on to 4
//    if (order == 6) break;         // stop, 7 and 8 never run
//    print('Delivered #$order');
//  }

// ----------------------------------------------
// 8. LOOP INSIDE A LOOP
// ----------------------------------------------

//  for (int row = 1; row <= 3; row++) {
//    String line = '';
//    for (int col = 1; col <= 3; col++) {
//      line += '${row * col} ';
//    }
//    print('Row $row: $line');
//  }
//
//  Inner loop runs COMPLETELY for each outer round.
//  3 x 3 = inner body runs 9 times.
//  Use different names: row, col — not i and i.

// ----------------------------------------------
// 9. BUILDING TEXT IN A LOOP
// ----------------------------------------------

//  String line = '';
//  line += 'a ';        // 'a '
//  line += 'b ';        // 'a b '
//
//  print() always makes a new line, so build first, print once.

// ----------------------------------------------
// 10. ERRORS AND PROBLEMS
// ----------------------------------------------

//  Undefined name 'i'
//    -> you used the counter AFTER the loop. It only lives inside.
//
//  Infinite loop — terminal never stops, NO error
//    -> nothing inside the while moves it toward false.
//       Press  Ctrl + C  to stop it.
//
//  "Dead code" grey hint
//    -> a value never changes, so a loop can never run. Not an error.
//
//  (If your terminal words an error differently, write its version here.)

// ----------------------------------------------
// 11. GOTCHAS
// ----------------------------------------------

//  i < 3 starts at 0     ->  0 1 2,  NOT 1 2 3
//  total = 0 INSIDE loop ->  resets every round, wrong total
//  while (x > 5) with x = 5  ->  runs 0 times, no error, just nothing
//  break / continue      ->  almost always inside an if
//  ; after do-while      ->  } while (x < 3);   forgetting it = error
