# Sample programs for language I

These are source programs for the Bantropic compiler project, not Java or Jasmin code. `.i` is our local convention for I source files; the supplied specification does not mandate a file extension. Each file is an independent program.

## Examples and expected results

| File | Entry routine | Arguments | Expected output values, in order | Purpose |
| --- | --- | --- | --- | --- |
| `01-print-number.i` | `show` | `42` | `42` | Print a number |
| `02-declare-variable.i` | `declare` | `10` | `10` | Declare and print a variable without reassignment |
| `03-assign-variable.i` | `change` | `10` | `20` | Reassign an existing variable |
| `04-maximum.i` | `maximum` | `7, 3` | `7` | Conditional selection |
| `05-square-function.i` | `showSquare` | `6` | `36` | Call an expression-bodied function |
| `06-while-sum.i` | `sumTo` | `5` | `15` | Sum using a while loop |
| `07-type-alias.i` | `showCount` | `5` | `5` | Use a declared type name |
| `08-break-search.i` | `firstDivisor` | `15` | `3` | Leave a loop with `break` |
| `09-continue-odd-sum.i` | `sumOdd` | `6` | `9` | Skip an iteration with `continue` in a `for` loop |
| `10-return-factorial.i` | `showFactorial` | `5` | `120` | Explicit `return` statement |
| `11-char-string.i` | `greet` | `World` | `Hello, World!` | `char` and `string` values, concatenation |
| `12-array-sum.i` | `sumArray` | none | `150` | Sized array and a `for` loop over its elements |
| `13-forward-declaration.i` | `checkEven` | `4` | `true` | Forward declaration and mutual recursion |
| `14-array-of-records.i` | `totalPrice` | none | `425` | Array whose elements are records |
| `15-recursion-fibonacci.i` | `showFibonacci` | `10` | `55` | Recursive function |
| `16-array-of-arrays.i` | `sumDiagonal` | none | `15` | Array of arrays |
| `17-record-of-records.i` | `buildAndShow` | none | `John, Innopolis` | Record with a record field |
| `18-matrix-multiplication.i` | `showProduct` | none | `30 24 18 84 69 54 138 114 90 189` | Array-of-arrays type alias as parameter and result, matrix product and trace |
| `18-matrix-multiplication.i` | `tribonacci` | `10` | `44` | Matrix exponentiation by repeated squaring |
| `19-student-ranking.i` | `rank` | `7, 82` | eight lines of student id, score and grade sorted by score, then `102`, then `4` | Array of records, insertion sort, binary search, pseudo-random generator |
| `20-text-analysis.i` | `analyze` | `A man, a plan, a canal: Panama` | `amanaP :lanac a ,nalp a ,nam A`, `7`, `10`, `6`, `true` | String indexing, `char` comparison, palindrome check |

Output values are specified independently of whitespace: exact print formatting is still to be defined.

## Advanced programs

These two programs are larger than previous ones and cover more language features at once by implementing more realistic and meaningful tasks.

| File | Entry routine | Arguments | Expected output values, in order | Purpose |
| --- | --- | --- | --- | --- |
| `21-expression-calculator.i` | `demo` | none | `7.0 10.5 71.0 2.75 0.30000000000000004 error error error` | Recursive-descent parser with forward declaration, global variables, `real` arithmetic |
| `21-expression-calculator.i` | `calc` | `1.5 * 4` | `6.0` | Evaluate one expression given as a string |
| `22-sudoku-solver.i` | `sudoku` | none | solved grid of nine rows, `true`, `4209` | Backtracking over a 9x9 board written in the source as readable text rows |
| `22-sudoku-solver.i` | `sudokuHard` | none | solved grid of nine rows, `true`, `49559` | Same solver on a harder puzzle |

`21-expression-calculator.i` supports `+`, `-`, `*`, `/`, parentheses, unary minus and decimal numbers with digits on both sides of the point. It prints `error` for malformed input and division by zero.

## Scope of this collection

The collection contains twenty independent programs covering output, variable declaration, reassignment, conditionals, function calls, loops with `break` and `continue`, `return`, `char` and `string` values, arrays, records, forward declarations and recursion, plus two advanced programs.