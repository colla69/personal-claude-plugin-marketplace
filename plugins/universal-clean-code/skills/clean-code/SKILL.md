---
name: clean-code
description: The house standard for clean code, holding only the rules measured to change what the model writes — callers above helpers, no flag arguments, commands apart from queries, no comment noise, no reaching through chains, side tasks kept out of business rules, wrapped third-party libraries, logic on the object whose data it uses, a type for a domain value such as money, one table for one choice, dependencies passed in, one constant for a value used in many files, structured logs, two designs sketched before a new module, composition over inheritance, no shallow wrappers, no pass-through variables, a clear stop on a corrupt input, precise names, the reason for a choice in a comment, and a usage example on a function a package exports. Use whenever writing new code — a function, a class, a service, an endpoint or a feature — designing a module, writing or changing a function, fixing a bug in a file, or calling a third-party library, or when the user mentions readability, maintainability, "clean up this module", "make this more readable" or "clean code". Also use when the code is pasted into the message, not only when it is in a file, and alongside any other standard that loads for the same task.
---

# Clean code standard

Cleanliness is not an end in itself. The test for every rule below is: *does this make the
code cheaper to change next month?* When a rule and that test disagree, the test wins.

This standard holds only the rules a measurement showed the model breaks without them.
A rule the model already follows costs every session and changes nothing.

## Functions

- Put a function above the helpers it calls, so the file reads top down, from the
  exported functions to the details.
- No boolean parameter that switches what a function does. Write two functions that
  share helpers, such as `report(orders)` and `emailReport(orders)`.
- A function either changes something or answers a question, never both. An `apply`
  that returns `{ ok }` is two functions: one that checks and one that applies, or an
  apply that throws when it can't.

## Design

- Before you write a new module, sketch two or more different designs for its
  interface in your reply, and say why the one you chose wins.
- Share code by composition: give each class the shared part as an object or a
  function. Never extend a class to reuse its code.
- No class or function that only wraps one call and adds nothing.
- Don't thread a value through a layer that only passes it on, such as a trace id
  through a service on its way to the repository. Reach it through a context, such as
  `AsyncLocalStorage`.
- Pass a function the services it calls, such as a mailer or a client, as parameters
  or through a factory. Don't import them inside it: a caller or a test can then hand
  it another.
- Give a domain value that carries a unit its own type, such as money as
  `{ amount, currency }`. A bare number beside a separate currency field gets added
  across currencies.
- Where a choice over the same values is made in two places, such as a status's label
  and its color, keep one table both read. Don't add a second `switch`, even when the
  file already has one: a new status added to one `switch` is missed in the other.
- Where a value such as a model name or a URL is used in more than one file, define it
  once as a constant that every file imports. Don't copy the string into a new file,
  even when the files beside it do: a change made in one copy is missed in the others.
- Put a new feature, such as a command, a route or a settings section, in a file of
  its own. Don't grow a file that every feature changes, such as one that wires up all
  the commands: two features built at the same time then change the same lines and
  stop on a merge conflict. Where every feature must add a line to one list, replace
  the list with discovery or registration. Don't split one idea over several files to
  get there.

## Errors

- If an input is broken past repair, such as a config file that isn't valid JSON, stop
  with an error that names the file and the problem.
- Log an event as data with named fields, such as
  `logger.error({ event: 'charge_failed', orderId, amount, reason })`, not as a
  sentence with the values inside. A search can then find it by field.

## Names

- Name a value for exactly what it holds, such as `cancelledCountByCustomerId`, never
  `count`, `counts`, `data` or `result`.

## Comments

When you change a file, leave its comments cleaner than you found them:

- Remove commented-out code, change-log and author headers, section banners and
  closing-brace comments such as `// end if`. Version control holds all of them.
- Remove a comment that only says what the next line does, and write none. A comment
  says why: a reason, a constraint, a warning.
- When the task gives a reason for a choice, such as a bug a change fixes, put it in a
  comment next to the code, not only in your reply.
- Give a function that a package exports for other projects, such as one reached from
  `main` in `package.json`, a doc comment that says what it is for and shows one call
  with its result, since a caller in another project reads it instead of the code.
  This is the one comment that may say what.
- Remove a function nothing calls or exports.

## Objects and boundaries

- Put logic on the object whose data it uses. A cost that reads only an order's
  weight and country is a method on `Order`, such as `order.shippingCost()`, not a
  function elsewhere that reads its fields. Otherwise a change to `Order`'s fields
  breaks code far from `Order`.
- Don't reach through a chain, such as `order.customer.address.country`. Ask the
  nearest object, through a method such as `order.country()`, or take the value as a
  parameter.
- Keep logging, retries and error handling for a side task out of the business rule.
  Wrap them around it, in the wiring or a decorator.
- Call a third-party library from one small module of yours, behind functions in your
  own terms, such as `charge(order)`. Turn its errors into your own types there, such as
  `PaymentDeclinedError`, so no caller imports the library or catches its errors.

## Where this yields

- **To the code around it**, for a small change, in style. Consistency within a file
  beats correctness against this standard. The comment rules, the one-table rule, the
  one-constant rule and the file-per-feature rule above are the exceptions.
- **To the more specific layers** for what is specific to them: a language's idioms and
  a framework's conventions.
