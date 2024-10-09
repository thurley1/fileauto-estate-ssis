# Synthetic corpus

Every file in this repository is **generated test data**. There is no real company, no real
customer, no real credential and no real loan here. The names, connection strings and passwords
are invented and exist so that static-analysis tooling has something lifelike to find.

Regenerate it with `scripts/generate-fileauto-estate-xl.py` (deterministic for a given seed).

## What is planted here

- Eight complete lineage paths: an inbound flat file, a package that loads a staging table, a
  procedure that promotes it into the live tables, a trigger that audits the write, and a report or
  portal page at the far end.
- `usp_ArchiveDynamic` builds its statement at run time, so a path reaching it must stop and say so
  rather than be bridged past.
- One report dataset whose command is built from an expression -- it names no table, so what it reads
  cannot be known.
- Procedure-backed report datasets, where the only route from the report to the data is through the
  procedure.
- Packages whose database connection is bound through a project parameter with no value in source --
  the common case, and distinct from a connection nobody configured.
- One package carrying its connection string inline, with a password.
- Precedence constraints written with the numeric `DTS:Value` codes the designer emits, including a
  failure branch and an `ExpressionAndConstraint` arm.
- Tables referenced by packages and procedures that no file in `Database/` defines.
