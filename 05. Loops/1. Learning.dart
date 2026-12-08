// ==============================================
// LESSON 5 — Loops
// ==============================================

/* WHAT IS A LOOP?

  if   asks ONCE    -> the code runs 0 or 1 time
  loop asks AGAIN   -> the code runs again and again, until the answer is false

  The for loop has 3 parts, separated by ;

      for (int i = 1;   i <= 5;   i++) {
           ^^^^^^^^^    ^^^^^^    ^^^
           START        CHECK     STEP
           runs once    before    after
                        every     every
                        round     round

        print('Order #$i');     <- the body: runs every round
      }

  i is the counter. It's just a variable — the name i is a habit, not a rule.
*/

/* HOW MANY?

  4 loops + 2 controls. You need all of them.

    for          you KNOW how many times          -> Examples 1, 2
    while        you DON'T know how many times    -> Example 3
    do-while     like while, but runs at least once  -> Example 5
    loop in loop a loop inside a loop             -> Example 6

    break        stop the loop now                -> Example 4
    continue     skip this round, go to the next  -> Example 4

  LATER (Lesson 6): for-in — a loop over a List.
    for (var dish in menu) { ... }
  It needs Lists, so it comes with them.
*/

/* GOAL FOR TODAY
  1. Repeat code a set number of times with for          -> Example 1
  2. Add up a total inside a loop                         -> Example 2
  3. Repeat until something happens with while            -> Example 3
  4. Skip a round with continue, stop with break          -> Example 4
  5. Know when do-while is different from while           -> Example 5
  6. Put a loop inside a loop                             -> Example 6
*/

// ------------------------------
// PREDICT FIRST — guess on paper, answers at the bottom
// ------------------------------

/*
  A)
  for (int i = 0; i < 3; i++) {
    print('i: $i');
  }

  B)
  for (int i = 1; i <= 10; i += 3) {
    print('i: $i');
  }

  C)
  int n = 5;
  while (n > 5) {
    print('Hi');
  }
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
  example6();
}

// ==============================================
// Example 1 — for: repeat a set number of times
// ==============================================

void example1() {
  for (int i = 1; i <= 5; i++) {
    print('Order #$i');
  }
  // Order #1
  // Order #2
  // Order #3
  // Order #4
  // Order #5

  // counting DOWN — start high, check >= , step with --
  for (int i = 3; i >= 1; i--) {
    print('Countdown: $i');
  }
  // Countdown: 3
  // Countdown: 2
  // Countdown: 1
}

/* KEY POINTS

  How Dart reads the first loop:

    round   i    i <= 5 ?    what happens
    1       1    true        print Order #1,  then i++ -> 2
    2       2    true        print Order #2,  then i++ -> 3
    3       3    true        print Order #3,  then i++ -> 4
    4       4    true        print Order #4,  then i++ -> 5
    5       5    true        print Order #5,  then i++ -> 6
    -       6    FALSE       stop

  The CHECK is asked BEFORE every round.
  The loop stops the first time the answer is false.

  Count up:     i = 1;  i <= 5;  i++
  Count down:   i = 3;  i >= 1;  i--
*/

/* WATCH OUT

  for (int i = 1; i <= 5; i++) { ... }
  print(i);
  -> ERROR: Undefined name 'i'.
     i was made inside the for ( ), so it disappears when the loop ends.
     Same rule as Lesson 4: a variable made inside { } lives only there.
     (Try it, and write your terminal's exact words here.)
*/

// ==============================================
// Example 2 — adding up a total inside a loop
// ==============================================

void example2() {
  int total = 0;                       // made BEFORE the loop

  for (int portion = 1; portion <= 3; portion++) {
    total += 45000;                    // add one portion every round
    print('After portion $portion: $total');
  }

  print('Total: $total');              // still usable after the loop
}
// After portion 1: 45000
// After portion 2: 90000
// After portion 3: 135000
// Total: 135000

/* KEY POINTS

  The "running total" pattern:
    1. make the variable BEFORE the loop, start at 0
    2. add to it INSIDE the loop with +=
    3. use the result AFTER the loop

  How Dart reads it:

    round   portion   total before   total += 45000
    1       1         0              45000
    2       2         45000          90000
    3       3         90000          135000

  If you put  int total = 0;  INSIDE the loop, it resets to 0 every round,
  and you can't print it after the loop.
*/

// ==============================================
// Example 3 — while: repeat until something happens
// ==============================================

void example3() {
  int total = 0;
  int items = 0;

  // add 35000 items until the cart reaches free delivery (100000)
  while (total < 100000) {
    total += 35000;
    items++;
    print('Item $items: total $total');
  }

  print('Free delivery after $items items');
}
// Item 1: total 35000
// Item 2: total 70000
// Item 3: total 105000
// Free delivery after 3 items

/* KEY POINTS

  for    -> you know the count before you start   ("5 orders")
  while  -> you know the GOAL, not the count       ("until 100000")

  How Dart reads it:

    check                 answer   what happens
    0 < 100000            true     total 35000,  items 1
    35000 < 100000        true     total 70000,  items 2
    70000 < 100000        true     total 105000, items 3
    105000 < 100000       FALSE    stop

  Nobody told the loop "3 times". The goal decided it.
*/

/* WATCH OUT — the infinite loop

  while (total < 100000) {
    items++;                 // forgot  total += 35000;
  }

  total never changes, so the check is ALWAYS true, and the loop never ends.
  No error message. The terminal just keeps running.

  To stop it: press  Ctrl + C  in the terminal.

  Rule: something INSIDE a while must move it toward false.
*/

// ==============================================
// Example 4 — continue and break
// ==============================================

void example4() {
  for (int order = 1; order <= 8; order++) {
    if (order == 3) {
      print('Skipped #$order - cancelled');
      continue;                       // skip the rest of THIS round
    }
    if (order == 6) {
      print('Stopped at #$order - courier full');
      break;                          // leave the loop completely
    }
    print('Delivered #$order');
  }
}
// Delivered #1
// Delivered #2
// Skipped #3 - cancelled
// Delivered #4
// Delivered #5
// Stopped at #6 - courier full

/* KEY POINTS

  continue  -> skip the rest of this round, go to the NEXT round
  break     -> stop the whole loop, NOW

    order 3:   continue   -> 'Delivered #3' is skipped, loop goes on to 4
    order 6:   break      -> loop ends. 7 and 8 never happen.

  Both are used INSIDE an if. On their own they would act every round.
*/

// ==============================================
// Example 5 — do-while: runs at least once
// ==============================================

void example5() {
  int attempt = 0;

  do {
    attempt++;
    print('Attempt $attempt');
  } while (attempt < 3);
  // Attempt 1
  // Attempt 2
  // Attempt 3

  // THE difference — the check is already false at the start:
  int x = 10;

  int whileCount = 0;
  while (x < 5) {
    whileCount++;
  }
  print('while body ran: $whileCount');        // while body ran: 0

  int doWhileCount = 0;
  do {
    doWhileCount++;
  } while (x < 5);
  print('do-while body ran: $doWhileCount');   // do-while body ran: 1
}

/* KEY POINTS

  while      CHECK first, then run    -> can run 0 times
  do-while   RUN first, then check    -> always runs at least 1 time

  do-while is rare. You'll mostly write for and while.
  Remember it exists, and the "at least once" rule.

  Don't forget the ;  after  while (...)  in a do-while.
*/

/* WATCH OUT
  VS Code may show a grey "Dead code" hint here, because x never changes.
  Same hint as Lesson 3 — not an error. The code still runs.
*/

// ==============================================
// Example 6 — a loop inside a loop
// ==============================================

void example6() {
  for (int row = 1; row <= 3; row++) {          // outer loop: 3 rows
    String line = '';                           // new empty line every row

    for (int col = 1; col <= 3; col++) {        // inner loop: 3 numbers
      line += '${row * col} ';                  // += also works on text
    }

    print('Row $row: $line');
  }
}
// Row 1: 1 2 3
// Row 2: 2 4 6
// Row 3: 3 6 9

/* KEY POINTS

  The inner loop runs COMPLETELY for every round of the outer loop.

    row 1:  col 1, 2, 3   -> 1 2 3
    row 2:  col 1, 2, 3   -> 2 4 6
    row 3:  col 1, 2, 3   -> 3 6 9

  3 rows x 3 cols = the inner body runs 9 times.

  Two new things here:
    line += 'text'   adds text to the end of a String  ('a' -> 'a text')
    print() always starts a new line, so we BUILD the row first, then print it.

  Use different counter names (row, col). Two loops both using i get confusing.
*/

// ==============================================
// PREDICTION ANSWERS
// ==============================================

/*
  A)  i: 0
      i: 1
      i: 2
      Starts at 0, and < 3 stops BEFORE 3. Runs 3 times, but 0 to 2.

  B)  i: 1
      i: 4
      i: 7
      i: 10
      i += 3 steps by 3. 10 <= 10 is true, so 10 prints. 13 stops it.

  C)  nothing at all.
      5 > 5 is false at the very first check, so the body never runs.
*/
