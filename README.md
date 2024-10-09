# SSIS

The Integration Services projects, and the database definitions they load into.

## Layout

| Path | Holds |
|---|---|
| `etl/` | one project per feed, each with its package and project parameters |
| `Database/` | the scripted-out schema, views, stored procedures and triggers |
| `Reports/` | the Reporting Services definitions and the shared data source |
| `deploy/` | deployment wrappers |

> The contents of `Database/` were scripted out of the live server and committed here so that the
> definitions sit beside the packages that use them. They are applied in the order
> `deploy/Deploy-Database.cmd` uses: tables, then views, then programmable objects.
