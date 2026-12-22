# Functions

- Split a function to separate a job or a level of detail, never because it is long.
- Keep a long function whole when it does one job in a straight line. Put blank lines between its steps.
- When you split, compose the pieces in the main function. Don't chain helpers that call helpers.

  Yes, the main function shows every step:

  ```ts
  function checkout(input: CheckoutInput): Receipt {
    const order = parseOrder(input);
    const priced = applyDiscounts(order);
    return createReceipt(priced);
  }
  ```

  No, each step hides the next:

  ```ts
  function checkout(input: CheckoutInput): Receipt {
    return parseAndPrice(input);
  }

  function parseAndPrice(input: CheckoutInput): Receipt {
    return priceAndCreateReceipt(parseOrder(input));
  }
  ```

- Point calls from specific to shared: the public function calls business functions, and those compose shared ones. A shared function never knows which business case it serves.

  Yes, each business function composes the shared one:

  ```ts
  function exportInvoices(invoices: Invoice[]): CsvFile {
    const rows = invoices.map(invoiceRow);
    return csvFile(rows);
  }

  function exportCustomers(customers: Customer[]): CsvFile {
    const rows = customers.map(customerRow);
    return csvFile(rows);
  }
  ```

  No, the shared function branches on every business case:

  ```ts
  function exportCsv(kind: ExportKind, records: ExportRecord[]): CsvFile {
    if (kind === "invoices") return invoicesCsv(records);
    return customersCsv(records);
  }
  ```

- When business functions clearly repeat the same composition, introduce a template that takes the parts that differ.

  ```ts
  function createExport<Item>(toRow: (item: Item) => Row): (items: Item[]) => CsvFile {
    return items => csvFile(items.map(toRow));
  }

  const exportInvoices = createExport(invoiceRow);
  const exportCustomers = createExport(customerRow);
  ```

- Keep one level of detail within a function.
- Name a one-off condition with a local variable, not a function.
- Keep decisions pure, and let the caller do the I/O.

  ```ts
  const refund = decideRefund(order, now);
  await saveRefund(refund);
  ```

- Group many parameters into an object. If they don't belong together, reconsider the split.
- Use a separate function instead of a boolean flag: `sendUrgentEmail(user)`, not `sendEmail(user, true)`.
- When flags can combine, take named options at the public entrypoint and compose separate functions inside it.

  ```ts
  export function sendEmail(user: User, options: EmailOptions = {}): Promise<void> {
    const email = createEmail(user);
    const prioritized = options.urgent ? markUrgent(email) : email;
    const prepared = options.silent ? muteNotification(prioritized) : prioritized;

    return deliver(prepared);
  }
  ```

- Put helpers below their caller inside a class, and above it everywhere else.
- Remove duplicated knowledge, not duplicated syntax. Merge copies only when they must change together.
