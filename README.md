
# Writing JUnit tests

Write tests as durable examples of what the application promises. A useful test catches meaningful regressions, stays green through behavior-preserving refactors, runs quickly, and is easy to understand and maintain.

## Workflow

1. Inspect the production code, existing tests, and build configuration. Follow the repository's JUnit version, assertion library, naming style, and test layout. Use JUnit Jupiter examples below only when they fit the project.
2. Identify the behavior or requirement the test should protect. Prefer domain behavior that a user or business stakeholder would recognize; do not create a test solely to exercise a class or line.
3. Choose the smallest test boundary that expresses that behavior. A unit is a behavior, which may involve multiple collaborating classes. Keep tests isolated from each other; replace shared, mutable resources that could make one test affect another.
4. Arrange the relevant inputs and state, perform one action, then assert the observable outcome. Keep each test focused on one behavior.
5. Prefer the simplest assertion style that fully describes the outcome. Use parameterized tests when several input cases describe the same behavior.
6. Review the test for coupling to implementation details, unnecessary doubles, branching, excessive setup, and external dependencies. Add or change only tests that serve the requested behavior.

## Test design

- Structure each test as **Arrange–Act–Assert** (Given–When–Then is also suitable). Separate the sections with blank lines or short comments when that improves readability.
- Keep one Act: one call that exercises the behavior. If a test performs several unrelated actions and checks, split it into focused tests.
- Keep tests linear. Represent alternatives as separate cases or a parameterized test instead of putting `if`/`switch` logic in the test.
- Keep setup proportional to the behavior. Extract repeated, meaningful setup into a small fixture or factory; avoid hiding the scenario behind a large generic test framework.
- Use descriptive names that communicate scenario and expected behavior, for example `rejectsOrderWhenInventoryIsInsufficient`. Match the repository's naming convention when it differs.
- A test may make several assertions when they jointly describe one behavior. If many assertions inspect fields of a returned value, consider asserting value equality or improving that value's equality semantics.
- Test public, observable behavior by default. Avoid asserting private state, call order, exact internal helper calls, or implementation structure.
- Prefer black-box tests derived from requirements. White-box tests are appropriate for utility code with substantial algorithmic complexity when the cases cannot be derived adequately from the public contract.

## Test doubles and boundaries

- Prefer real in-memory collaborators when they are cheap, deterministic, and do not couple tests to shared state. Isolate tests from each other, not every production class from every other class.
- Use a **stub** to provide indirect input to the system under test. Assert the resulting behavior; do not verify that the stub was queried.
- Use a **mock** only when verifying a command whose side effect crosses the application boundary and is externally observable, such as publishing a message or sending a notification. Verify the meaningful effect, not incidental call details.
- Avoid mocking value objects, domain entities, or collaborators merely to make a unit test smaller. Excessive interaction assertions create false failures when implementation changes without changing behavior.
- Keep unit tests in process and fast. Cover database and other managed dependencies with integration tests using real instances where practical. Replace unmanaged external systems with mocks at the boundary. Use integration tests for a happy path and edge cases that cannot be covered at unit level.

## Outcomes and quality

- For pure calculations, use output-based tests: given inputs, assert the returned value.
- When behavior changes state, assert the meaningful resulting state rather than the sequence of internal mutations.
- For externally visible commands, assert the boundary effect with a mock or fake.
- Test normal cases, important edge cases, and failure outcomes from the behavior contract. Do not equate executing a line or branch with verifying its possible outcomes.
- Treat coverage as a diagnostic signal for untested code, not as a score of test quality or a completion target. Prioritize complex, domain-significant logic.
- Keep tests deterministic: control time, randomness, and other hidden inputs through explicit inputs or injectable dependencies where appropriate.
- Keep the feedback loop short. Avoid network, filesystem, database, or service setup in unit tests; place such checks in integration tests.

## JUnit Jupiter examples

Use the project's assertion library and conventions if they differ.

```java
@Test
void rejectsOrderWhenInventoryIsInsufficient() {
    // Arrange
    Order order = orderWithQuantity(3);
    Inventory inventory = inventoryWithQuantity(2);

    // Act
    Result result = orderService.place(order, inventory);

    // Assert
    assertEquals(Result.rejected("insufficient inventory"), result);
}
```

For equivalent input/output cases, use `@ParameterizedTest` and a source supported by the project, such as `@CsvSource` or `@MethodSource`. Keep each row understandable and give the test a name that includes the relevant input when the framework supports it.

For exception behavior, assert the documented exception and, when meaningful, its contract (such as a stable message or error code). Avoid asserting stack traces or incidental exception internals.

## Completion check

Before finishing, confirm that each added test maps to an intended behavior, has one clear action, asserts an observable outcome, is independent and deterministic, and follows the repository's existing test conventions. Report any relevant verification performed and whether it passed.
