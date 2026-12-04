
# Reviewing JUnit tests

Assess whether tests protect meaningful behavior while remaining trustworthy, quick, and maintainable. The review is read-only: report problems and their evidence without changing production or test code.

## Review workflow

1. Establish the requested scope. If the user names files, directories, or a change range, review those. Otherwise locate the project's Java test sources and review the existing JUnit tests in scope.
2. Read the build configuration, repository guidance, relevant production code, existing tests, and available requirements or domain documentation. Follow the project's JUnit version and conventions. Use production code to understand test behavior, not to excuse tests that assert internal implementation details.
3. Review each test method (including each parameterized test as one test with its input cases). For each, determine the behavior it claims to protect, what outcome it observes, and how its setup and dependencies affect reliability and cost.
4. Record a finding only when the code provides concrete evidence of a meaningful weakness. Cite the test file and the narrowest useful line or range, explain the risk, and suggest a focused correction.
5. Summarize the overall suite, including strengths and areas not covered by the requested scope. Do not infer that a behavior is untested from one file if other relevant tests may cover it; search the suite before making that claim.
6. Return the report in the response. Write a report file only when the user asks for one or specifies a destination.

## Review dimensions

Evaluate every test against these dimensions. A test can have strengths and weaknesses at the same time.

### Behavior and regression protection

- The scenario maps to a meaningful requirement or domain behavior, rather than merely executing a class, method, line, or branch.
- Assertions distinguish the expected outcome from relevant incorrect outcomes. Execution or coverage alone is not evidence that outcomes were verified.
- Important normal, boundary, and failure cases are represented where the behavior contract calls for them. Confirm suite-wide gaps before reporting missing coverage.
- Give greater attention to complex, domain-significant logic than to trivial plumbing or framework-generated behavior.

### Resistance to refactoring

- The test observes the public result, meaningful state change, or externally visible side effect.
- Flag tests coupled to private members, exact call sequences, internal helper calls, or incidental implementation structure when a behavior-preserving refactor could break them.
- Interaction verification is appropriate for commands crossing an application boundary with externally visible effects. Stub interactions, call counts, and ordering are not behavior assertions by themselves.
- White-box testing can be justified for utility code with substantial algorithmic complexity. Judge it against that exception before raising a finding.

### Isolation and test doubles

- Tests do not depend on execution order, shared mutable state, or another test's setup.
- Replacing every collaborator with a mock is not a quality goal. Prefer cheap deterministic in-memory collaborators when they make behavior clearer.
- A stub supplies input; the test should verify the resulting outcome rather than that the stub was called.
- Mocks are useful for externally visible command effects. Mocking entities, value objects, or implementation-only collaborators is a likely source of brittle tests.
- Distinguish unit tests from integration tests. Real managed dependencies (such as a database) belong in integration coverage where practical; unmanaged external systems can be replaced at the boundary. Do not mark an integration test as a bad unit test simply because it is not isolated from a database.

### Speed, determinism, and maintainability

- Unit tests should run in process with no network or other out-of-process dependency. Such setup belongs in integration tests.
- Flag uncontrolled time, randomness, environment, filesystem, or global mutable state when it can make results nondeterministic or slow. Consider whether the test is explicitly an integration test before raising this finding.
- Tests should be straightforward to read as Arrange–Act–Assert or Given–When–Then, with one clear action and no branching logic.
- Several assertions are acceptable when they jointly specify one behavior. Large setup or assertion sections are findings only when they obscure the behavior, duplicate substantial setup, or indicate a missing useful abstraction.
- Similar cases may use parameterized tests when that improves clarity. Do not require parameterization as a style rule.

## Finding threshold and severity

Report actionable issues, not preferences. For each finding, identify the likely consequence: missed regression, false positive after refactoring, flaky or order-dependent result, slow feedback, or high maintenance cost. If the evidence is ambiguous, describe the uncertainty and lower the severity or omit the finding.

Use these levels:

- **High** — a test can pass despite a significant behavior failure, or is likely to fail nondeterministically or because of ordinary behavior-preserving refactors in a critical area.
- **Medium** — a concrete, material weakness reduces regression protection, isolation, speed, or maintainability, but does not invalidate the test suite broadly.
- **Low** — a localized improvement with limited impact. Include only when the correction is clear and worthwhile.

Do not treat coverage percentage, test count, naming style, assertion-library choice, or the absence of one prescribed pattern as standalone defects. Do not invent a numeric quality score; the four quality attributes are trade-offs and cannot be measured precisely from source alone.

## Report format

Use this structure, omitting empty sections:

```markdown
# JUnit test review

## Scope
- Directories/files or change range reviewed
- Any important review limitation

## Summary
One short paragraph describing suite strengths and the main risks.

## Findings
### [Severity] Short issue title
- **Test:** `path/to/TestClass.java:line` (method `testName`)
- **Principle:** regression protection / refactoring resistance / isolation / speed / maintainability
- **Evidence:** specific assertion, setup, interaction, or dependency that causes the concern
- **Risk:** likely failure mode or behavior left unverified
- **Improvement:** focused change that would address it

## Coverage observations
- Important behavior areas reviewed and any suite-wide gaps confirmed

## Checks
- Read-only source review; tests were not run (or list commands and results if test execution was requested and performed)
```

Order findings by severity, then by source location. Group repeated instances only when the cause and remedy are the same; still list every affected test location. Use repository-relative paths and line numbers so the developer can navigate directly. Keep each finding self-contained and actionable.

## Completion check

The review is complete when every in-scope test has been assessed, every reported issue has code evidence and a reasoned impact, suite-wide gap claims have been checked across the available tests, and the report clearly states its scope and limitations.
