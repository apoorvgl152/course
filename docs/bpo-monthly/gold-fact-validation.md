# Gold FACT conversion validation

Scope: `wf_DIM_ALM_LCR_PRODUCT.txt`, `wf_MONTHLY_BPO_FILES_STG1_parent.txt`, and `wf_MONTHLY_BPO_FILES_DIMENSIONS.txt`. No FACT inventory, owner, status, or dates were supplied. Nothing below is inferred from a name alone.

`wf_MONTHLY_BPO_FILES_STG1.txt` is 309 lines. Only the top of the file was readable. Mapping `m_DROP_AND_ADD_PARTITIONS` reads flat file `PARTITIONED_TABLES` (`FILE NAME: NO`) with `TABLE_NAME`, `LOAD_FREQ`, `NUMBER_OF_PARTITIONS`, and `OWNER`. Expression `exp_VALIDATE_PARMS` trims and uppercases the names, defaults a null or below-1 partition count to 1, and sets `PARTITION_DATE` with `TRUNC(SYSDATE, 'DD')`. Filter `fil_REMOVE_BAD_PARMS` keeps rows whose load frequency is a Daily, Weekly, or Monthly code and whose table name and owner are not empty. The exact `INSTR` literal needs verification. No target table, FACT table, or DIM table is in the visible portion.

The two monthly files are each 28 lines and are fully visible. Both are mapping `m_NULL_PROCESS`: flat file `DUMMY_IN` (`FILE NAME: NO`, one string column `DUMMY_FIELD`) passes through expression `EXPTRANS` into flat file `DUMMY_OUT` (`FILE NAME: Not Specified`). SQL, join, and filter are empty. `DUMMY` is nullable and not a key. There is no FACT table, no DIM table, and no real source system.

## 1. FACT tables successfully identified

None. The only fully visible target is `STG2_DIM_ALM_LCR_PRODUCT`, loaded by mapping `m_INSERT_STG2_DIM_ALM_LCR_PRODUCT`. That is a dimension staging table, not a fact.

## 2. FACT tables with no workflow

The FACT inventory was not attached, so this list cannot be filled. For the file that was shown, no FACT target appears.

## 3. Multiple workflows for the same FACT

Not identified. No FACT target was visible.

## 4. Multiple source systems for the same FACT

Not identified. No FACT target was visible.

The visible source definition is Oracle, database `DEVM`, schema `STAGEWM`, table `STG1_ALM_LCR_PRODUCT_FILE`. That names where the staging table lives. An upstream BPO source system is not in the visible mapping.

## 5. DIM tables used as lookups or mapping dependencies

- `STG2_DIM_ALM_LCR_PRODUCT` is the load target of `m_INSERT_STG2_DIM_ALM_LCR_PRODUCT`. It is not used as a lookup in the visible steps. Source filter: `ETL_LOAD_DATE = (select max(etl_load_date) from STG1_ALM_LCR_PRODUCT_FILE)`. `DEPOSIT_TYPE` is on the file source and is not mapped to this target.
- `m_INSERT_DIM_CODE_VALUES_DEPOSIT_TYPE` starts later in the same file. Only the mapping name and source `STG1_ALM_PRODUCT_LCR_FILE` were in frame. Its target table was not visible, so it is not recorded as a confirmed DIM.

## 6. Missing or ambiguous source tables

- `STG1_ALM_LCR_PRODUCT_FILE` is confirmed for the first mapping.
- `STG1_ALM_PRODUCT_LCR_FILE` is named on the second mapping. Needs Verification: the rest of that mapping was not in the video.
- A second tab, `wf_DIM_ALM_IRR_PRODUCT.txt`, was open. Its contents were not shown, so it is excluded.

## 7. Workflow name versus FACT target

Needs Verification. The visible text starts at `MAPPING`, not at a `WORKFLOW` element. The file name is `wf_DIM_ALM_LCR_PRODUCT.txt`. That name is not treated as a confirmed workflow name. No FACT target exists in the visible text to compare against.

## Fields left blank on purpose

Code Conversion Assigned To, Status, Start Date, ETA, and Actual End Date are Not Identified. No tracking sheet was supplied, and those fields are not taken from the TXT.
