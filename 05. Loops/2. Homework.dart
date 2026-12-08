// ==============================================
// LESSON 5 — HOMEWORK
// Loops
// ==============================================

void main() {
  task1();
  task2();
  task3();
  task4();
  task5();
}

// ==============================================
// TASK 1 — Order numbers
// ==============================================

/*
  GIVEN:  int orders = 5

  WHAT:   Print one line for every order, from 1 up to the number in orders.

  USE:    for

  TEST:   run it 2 times, changing only orders

    orders = 5   ->   Order #1
                      Order #2
                      Order #3
                      Order #4
                      Order #5

    orders = 3   ->   Order #1
                      Order #2
                      Order #3
*/

void task1() {

}

// ==============================================
// TASK 2 — Running total
// ==============================================

/*
  GIVEN:  int price    = 32000
          int portions = 4

  WHAT:   Add one portion at a time.
          After EVERY portion, print the total so far.
          After the loop, print the final total.

  USE:    for
          +=
          a total variable made BEFORE the loop   (Example 2)

  TEST:   run it 2 times, changing only portions

    portions = 4   ->   Portion 1: 32000
                        Portion 2: 64000
                        Portion 3: 96000
                        Portion 4: 128000
                        Total: 128000

    portions = 2   ->   Portion 1: 32000
                        Portion 2: 64000
                        Total: 64000
*/

void task2() {

}

// ==============================================
// TASK 3 — Reach free delivery
// ==============================================

/*
  GIVEN:  int price = 27000      (the price of one item)
          free delivery starts at 100000

  WHAT:   Keep adding one item to the cart
          while the total is LESS than 100000.
          After every item, print the item number and the total.
          After the loop, print how many items it took.

    You don't know how many items it takes. The goal decides.

  USE:    while
          +=  and  ++
          2 variables made BEFORE the loop: total and items

  TEST:   run it 2 times, changing only price

    price = 27000   ->   Item 1: 27000
                         Item 2: 54000
                         Item 3: 81000
                         Item 4: 108000
                         Free delivery after 4 items

    price = 50000   ->   Item 1: 50000
                         Item 2: 100000
                         Free delivery after 2 items

    The second test is the EDGE: 100000 is not LESS than 100000, so it stops.
*/

void task3() {

}

// ==============================================
// TASK 4 — Courier route
// ==============================================

/*
  GIVEN:  int lastOrder  = 10
          int cancelled  = 4
          int courierFull = 7

  WHAT:   Go through orders 1 to lastOrder.

    order is cancelled     ->  print 'Skipped #4',          then go to the next order
    order is courierFull   ->  print 'Courier full at #7',  then stop everything
    any other order        ->  print 'Delivered #1'  (its own number)

  USE:    for
          if
          continue  and  break    (Example 4)

  TEST:   run it 2 times, changing only cancelled and courierFull

    cancelled = 4, courierFull = 7   ->   Delivered #1
                                          Delivered #2
                                          Delivered #3
                                          Skipped #4
                                          Delivered #5
                                          Delivered #6
                                          Courier full at #7

    cancelled = 2, courierFull = 5   ->   Delivered #1
                                          Skipped #2
                                          Delivered #3
                                          Delivered #4
                                          Courier full at #5
*/

void task4() {

}

// ==============================================
// TASK 5 — Multiplication table
// ==============================================

/*
  GIVEN:  int size = 4

  WHAT:   Print a multiplication table, size rows by size columns.
          Each row is ONE line. Each number = row x column.

  USE:    a for inside a for                 (Example 6)
          a String line, built with +=, printed once per row

  TEST:   run it 2 times, changing only size

    size = 4   ->   Row 1: 1 2 3 4
                    Row 2: 2 4 6 8
                    Row 3: 3 6 9 12
                    Row 4: 4 8 12 16

    size = 2   ->   Row 1: 1 2
                    Row 2: 2 4
*/

void task5() {

}
