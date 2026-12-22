# Tests

- Test through the public entrypoint only, as a black box. Any exported function counts as public. Don't test internal steps.
- Don't test libraries. Avoid tests that only check how I/O is called. When one is needed, mock the dependency and check the calls.
- Name a test `<method>: <given>, <expectation>`. Where a test's name must be an identifier, use `test_<method>__<given>__<expectation>` in Python and `@DisplayName` in Java.
- Build test data with a builder, so only the fields that matter are visible.

  ```ts
  test("decideRefund: paid 31 days ago, denies the refund", () => {
    const order = paidOrder({ paidAt: daysBefore(today, 31) });

    expect(decideRefund(order, today).kind).toBe("denied");
  });
  ```

- Write one test per case. Use a table only for more than three edge cases of the same rule.
- Check one behavior per test, with as many asserts as it needs.
- Call setup inside each test, not in `beforeEach`.
