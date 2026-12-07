# Contributing

Use Rust 1.99.1 as pinned by `rust-toolchain.toml`.

Before pushing (fast formatting, compile/typecheck, clippy, and unit/doc test gate with capped parallelism; also run by `.githooks/pre-push`):

```bash
make verify-push
```

Before a release or any metadata/naming/type behavior change (full gate including packaging, publish dry-run, all DBMS/SeaORM compatibility fixtures, and security/license checks):

```bash
make verify-full   # alias: make verify
```

A new DBMS backend is accepted only with a synthetic integration fixture, deterministic generation tests, compiled CLI coverage, documented type semantics, and an ORM/codegen compatibility gate where applicable.

Never weaken stale-rule, unknown-type, collision, or credential-redaction checks to make a fixture pass. Do not commit credentials, private schemas, customer data, or unrelated generated sources.
