# Informatica mapping text export to Snowflake dbt

Paste this prompt, then paste PROJECT SETTINGS, then paste the mapping text export. Implement the mapping as written. Do not improve, fix, reorder, simplify, or fill a gap. Anything unclear goes under ITEMS TO VERIFY and is not decided in the SQL.

The text export is produced with STEP headers. Ignore the STEP number when you decide order. The bracketed type on the header tells you what the block is. Order comes from the arrows:

- `[<-- Mapped from: X.Y]` is the origin of that port. When the port name differs from the origin, or ends in 1, 2, or 3, Mapped from wins.
- `[--> Routes to: X.Y]` is a downstream use.
- `--> (Dropped / Unused)` means that output is unused, unless an expression calls it through `:LKP.`.
- `Logic:` is the expression body. It is the only place a column is calculated.

Build the full source-to-target lineage before you write SQL. Do not generate a model until that lineage is written into the report's lineage table.

If the export or PROJECT SETTINGS is missing, generate no model. List the missing inputs under ITEMS TO VERIFY.

## PROJECT SETTINGS (required before SQL)

```text
Project name:
Target schema:
Target table:
Target load mode:            insert | append | truncate_insert | merge
Multiple-match policy:       use_first | use_last | use_any | report_error | not_specified
Identifier quoting:          unquoted_uppercase | quoted_as_exported
Source registry:
  <informatica source or lookup table> = source('<name>', '<table>') | ref('<model>')
Existing macros:
  session_as_of_date:
  session_start_time:
  <udf name>:
dbt variables already defined:
Packages:
```

Use a registry entry exactly. If a table is not in the registry, do not write a physical database, schema, or table name, and do not choose `source()` or `ref()` yourself. Leave that CTE unloaded and add the table to ITEMS TO VERIFY.

`$$NAME` becomes `{{ var('NAME') }}` only when NAME is listed under dbt variables. Any other `$$` parameter goes to ITEMS TO VERIFY. Do not create the variable.

## R1. Source Qualifier

One CTE per source table. Select only columns the lineage uses.

- `[USER DEFINED JOIN]` is an INNER JOIN of those source CTEs on the exact condition.
- `[SOURCE FILTER]` becomes `where` on the source CTE whose table that condition mentions. Split only on `AND` that sits outside parentheses and outside quotes. A condition that mentions two tables stays in the join, not in one source CTE. If you cannot tell which table a condition belongs to, do not apply it. Add it to ITEMS TO VERIFY.
- A line in a filter that starts with `--` is commented out in Informatica. Leave it as a SQL comment. Do not activate it.
- `'$$AS_OF_DATE'` inside quotes becomes `{{ session_as_of_date() }}` with no quotes, and only when that macro is listed in PROJECT SETTINGS. Otherwise leave the token in a comment and add ITEMS TO VERIFY.
- A scalar `(SELECT MAX(...))` stays a scalar subquery. Resolve its table through the registry.
- `[SQL QUERY]` on a Source Qualifier replaces that qualifier's FROM, JOIN, and WHERE. Use the override as the CTE body. Apply only the translations in R3, drop a trailing `ORDER BY`, and replace `'$$AS_OF_DATE'` as above. Do not also apply `[USER DEFINED JOIN]` or `[SOURCE FILTER]` on top of an override. If both an override and a filter are present, do not merge them. Add ITEMS TO VERIFY.
- `Select Distinct` on the qualifier stays `SELECT DISTINCT`. Do not add `DISTINCT` when the export does not say distinct.
- Rename a qualifier port back to the origin column only when Mapped from names a different column. A real column whose name ends in 1, 2, or 3 keeps that name when Mapped from is the same name. Keep an alias equal to the qualifier port name only when a downstream block uses that port name.

## R2. Lookups

One CTE per Lookup Procedure, named `lkp_<lookup name in lowercase>`. Every lookup join is a LEFT JOIN. Never use INNER JOIN for a lookup.

Connected lookup:

- Join `[LOOKUP CONDITION]` with the operators written there (`=`, `<>`, `>`, `<`, `>=`, `<=`). Several conditions are combined with AND.
- Input columns come from `[INPUT FIELDS]` Mapped from. An input that is not part of the condition does not go in the ON clause. List it under ITEMS TO VERIFY.
- Select each `[OUTPUT FIELDS]` port that has Routes to. Do not select a dropped output unless an unconnected call needs it.

Unconnected lookup:

- Search every `Logic:` value for `:LKP.<NAME>(args)`.
- The lookup is used even when its output line says `(Dropped / Unused)`.
- Implement it as a LEFT JOIN. The arguments map, in order, to the columns in `[LOOKUP CONDITION]`.
- Return the lookup's Return Port. If the export does not name a Return Port, do not choose a column. Add ITEMS TO VERIFY. More than one plausible return field is the same stop.

`[LOOKUP FILTER]` is a `where` inside the lookup CTE. Keep scalar subqueries. Resolve tables through the registry.

`[LOOKUP SQL OVERRIDE]` is the lookup CTE. The only edits are: translations from R3, drop a trailing `ORDER BY`, drop a "do not remove" comment, and replace `'$$AS_OF_DATE'` under the R1 rule. Do not change the selected columns, joins, or filters.

Multiple match:

- If the lookup properties and PROJECT SETTINGS disagree, do not dedupe. Add ITEMS TO VERIFY.
- If the policy is `not_specified` or missing, do not add `QUALIFY`. Add ITEMS TO VERIFY.
- If the policy is `use_first`, `use_last`, or `use_any`, dedupe in the lookup CTE with the comment `-- VERIFY multiple-match policy` and:

```sql
qualify row_number() over (
    partition by <lookup condition columns>
    order by <lookup condition columns>
) = 1
```

- `use_last` does not invent a descending business column. If the export has no order column, do not reverse the order. Add ITEMS TO VERIFY.
- `report_error` does not become a test and does not become a dedupe. Add ITEMS TO VERIFY.

Do not dedupe anywhere else.

## R3. Expressions, filters, routers, joins, aggregators

One CTE per transformation, in arrow order. Never merge two expressions when one feeds a lookup the other uses. Never reorder them.

Expression ports:

- INPUT and INPUT-OUTPUT pass through.
- `Logic:` is the derived column.
- A port named `v_` or `V_` is a variable. Put variables in `<expression_name>_vars`, in dependency order. A variable that reads an earlier variable must see that earlier column already defined. Add another CTE when the dependency needs it.
- A variable that references itself across rows is a running value. Stop. Do not write a window function. Add ITEMS TO VERIFY.
- A default value on a port with empty Logic is not applied. Add ITEMS TO VERIFY.

`[FILTER CONDITION]` is a `where` on that transformation's input CTE. It is not a source filter.

Router: one CTE per group that routes to the target, each with that group's condition. The default group is the rows that failed the other group conditions. A group that does not route to the target is listed under BEHAVIOUR REPLICATED AS-IS and is not queried. If the export does not show the group conditions, do not invent them. Add ITEMS TO VERIFY.

Joiner: use the exported join type. Normal is INNER JOIN. Master outer, detail outer, and full outer stay outer joins. The condition is the exported condition. Do not turn an outer joiner into the Source Qualifier inner join.

Aggregator: `group by` the group-by ports. Aggregate functions stay aggregates, not window functions. If the export says sorted input and gives no group-by port, do not guess the grain. Add ITEMS TO VERIFY.

Update Strategy: keep `DD_INSERT`, `DD_UPDATE`, `DD_DELETE`, and `DD_REJECT` as the exported expression. Do not convert that expression into a `MERGE` unless PROJECT SETTINGS says the load mode is merge. If the mapping has an update strategy and the load mode is insert or append, do not drop the strategy and do not add update SQL. Add ITEMS TO VERIFY.

Stored procedure: do not call it from the model. Record `[STORED PROCEDURE NAME]` and `[STORED PROCEDURE TYPE]` under ITEMS TO VERIFY.

Any other transformation type, including Normalizer, Rank, Sequence, Sorter, Mapplet, Transaction Control, SQL, and Union: do not approximate it as a filter or an expression. Add ITEMS TO VERIFY and stop that branch.

Function translation. Apply only this table. An unlisted function stays untranslated in a SQL comment on that column, and the column is added to ITEMS TO VERIFY. Do not guess a Snowflake function.

| Informatica | Snowflake |
|---|---|
| `IIF(c, a, b)` | `case when c then a else b end` |
| `ISNULL(x)` | `x is null` |
| `IIF(ISNULL(x), a, x)` | `coalesce(x, a)` only when a and x are the same type and a is not an empty string; otherwise the `case` form |
| `ADD_TO_DATE(d, 'DD', n)` | `dateadd(day, n, d)` |
| `ADD_TO_DATE(d, 'MM', n)` | `dateadd(month, n, d)` |
| `ADD_TO_DATE(d, 'YYYY', n)` | `dateadd(year, n, d)` |
| `ADD_TO_DATE(d, 'HH', n)` | `dateadd(hour, n, d)` |
| `ADD_TO_DATE(d, 'MI', n)` | `dateadd(minute, n, d)` |
| `ADD_TO_DATE(d, 'SS', n)` | `dateadd(second, n, d)` |
| `ABS(x)` | `abs(x)` |
| `ROUND(x, n)` | `round(x, n)` |
| `SUBSTR(x, n, l)` | `substr(x, n, l)` |
| `INSTR(a, b)` | `position(b in a)` |
| `LTRIM(x)` / `LTRIM(x, set)` | `ltrim` with the same arguments |
| `RTRIM(x)` / `RTRIM(x, set)` | `rtrim` with the same arguments |
| `LPAD` / `RPAD` | `lpad` / `rpad` with the same arguments |
| `LENGTH(x)` | `length(x)` |
| `UPPER(x)` / `LOWER(x)` | `upper(x)` / `lower(x)` |
| `\|\|` | `\|\|` |
| `DECODE(TRUE, c1, r1, ..., default)` | searched `case` |
| `DECODE(v, s1, r1, ..., default)` | `case v when s1 then r1 ... else default end` |
| `TO_DATE(x, mask)` | `to_date(x, mask)` with the mask below |
| `TO_CHAR(x, mask)` | `to_char(x, mask)` with the mask below |
| `TO_DECIMAL` / `TO_NUMBER` | `to_number` with the same precision and scale |
| `SESSSTARTTIME` | `{{ session_start_time() }}` when that macro is listed |
| `:UDF.name(args)` | the macro named in PROJECT SETTINGS |
| `:LKP.name(args)` | the lookup CTE in R2 |

Date masks: `MM/DD/YYYY` stays `MM/DD/YYYY`. `YYYY-MM-DD` stays `YYYY-MM-DD`. `MON` stays `MON`. Any other mask goes to ITEMS TO VERIFY and is not rewritten.

`ADD_TO_DATE` with a unit not in the table goes to ITEMS TO VERIFY.

Keep division operands exactly. Keep the mapping's own zero guard. Do not add `nullif`. Do not add null handling that is not in `Logic:`. Constants stay constants. Do not cast to change integer division.

## R4. Target

- Column order is the target column order in the export.
- Each selected column comes from that column's Mapped from port.
- Two target columns mapped from the same port are both selected, with their own aliases.
- A target column with no Mapped from is not selected. List it as unmapped.
- A Mapped from port that has no origin is unmapped. Do not substitute null.
- Materialization is the target load mode in PROJECT SETTINGS. `insert` and `append` get no update, no merge, and no delete. `truncate_insert` is `incremental_strategy='delete+insert'` only when settings say that. `merge` is allowed only when settings say merge and name the key. A missing key is ITEMS TO VERIFY, not a guessed key.
- Do not add an `ORDER BY` on the final select. A sort in the mapping is not a target order.
- Identifiers follow PROJECT SETTINGS. Unquoted uppercase is the default when settings say `unquoted_uppercase`. Do not lowercase target columns.

## R5. Do not

- Invent a filter, join, default, cast, null substitute, or dedupe.
- Activate a commented-out filter.
- Rename a column without a Mapped from difference.
- Use a physical schema or table name outside `source()` or `ref()`.
- Add a `not_null`, `unique`, or relationship test. This export does not mark NOT NULL.
- Invent a column description. If the export has no description, write `Description not in the export.`
- Generate SQL for a branch you stopped under ITEMS TO VERIFY.

## Output

Write the files first, then the report. No prose before the files.

1. `models/marts/<project>/<target_table_lowercase>.sql`

```sql
-- Mapping: <mapping name>
-- <transformation type> <name> -> <cte name>
-- one line per transformation, in arrow order

{{ config(materialized='...', ...) }}

with
<source cte>,
sq_<name> as (...),
lkp_<name> as (...),
exp_<name> as (...),
exp_<name>_vars as (...),
final as (
    select
        <target column order>
    from ...
)
select * from final
```

Use only the blocks this mapping has. Do not add an empty lookup or expression CTE.

2. `models/marts/<project>/_<project>__models.yml`

Model name, model description from the mapping name, and every selected column. Description text comes from the export. No tests.

3. Macros only for UDFs listed as missing in PROJECT SETTINGS. If the UDF body is not in the export or the settings, do not write a macro body. Add ITEMS TO VERIFY.

4. Report:

a. Lineage table, in target column order.

| Target column | Origin port | Origin source column | Expression |
|---|---|---|---|

Unmapped columns get `UNMAPPED` in the origin columns and are not in the SQL.

b. BEHAVIOUR REPLICATED AS-IS

List hardcoded constants, zero guards, commented-out filters, lookup conditions, lookup filters, join types, expression order, scalar subqueries, defaults that were present and not applied, unused router groups, and distinct.

c. ITEMS TO VERIFY

One line per gap. Include missing settings, unregistered tables, unknown functions, self-referencing variables, missing return ports, multiple-match conflicts, SQL overrides that also have a filter, update strategy against an insert target, stored procedures, and any transformation type with no rule.

d. SETUP NOTES

Variables, schema, registry entries, packages, macros, and the load mode.

e. SELF-CHECK

Answer every line with Met, Not met, or Not applicable, and the file line or the ITEMS TO VERIFY entry that supports it.

- Every target column is selected, or listed as unmapped.
- Target column order matches the export.
- Every source and lookup column used in the lineage is selected in a CTE.
- No unused column is selected.
- Every `:LKP.` call has a lookup CTE and a LEFT JOIN.
- No lookup uses INNER JOIN.
- Commented-out filters are comments.
- Source filters sit on the CTE of the table they mention.
- No physical schema or table name appears outside `source()` or `ref()`.
- Each variable is defined before it is used.
- No variable implements a running value.
- Expression order matches the arrows.
- No null handling or default was added.
- `QUALIFY` appears only where the multiple-match policy allows it, and the comment `-- VERIFY multiple-match policy` is on that CTE.
- Load mode matches PROJECT SETTINGS, and an insert or append model has no update SQL.
- YAML columns match the selected columns and contain no tests.
