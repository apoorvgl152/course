# BPO monthly workflows, in plain language

These notes cover only what was readable in the videos and screenshots. A name on a file tab is not treated as a fact table or a workflow name unless the text itself shows it.

No fact table appeared in any of the files. Owner, status, and dates stay blank because no tracking sheet with those fields was supplied.

## wf_DIM_ALM_LCR_PRODUCT.txt

385 lines. Two videos show the top of the file. The open mapping is `m_INSERT_STG2_DIM_ALM_LCR_PRODUCT`.

What it does, step by step:

1. Read `STG1_ALM_LCR_PRODUCT_FILE` in Oracle database `DEVM`, schema `STAGEWM`.
2. Keep only the newest file. The filter is `ETL_LOAD_DATE` equal to the maximum `ETL_LOAD_DATE` on that table. The date is a filter, not a column written to the target.
3. Copy product attributes: product code, minimum balance, maximum balance, description, active flag, source system name.
4. If account type code is numeric, pad it on the left with zeros to 2 characters. If it is not numeric, keep the original value. The non-numeric branch was at the edge of the frame.
5. Rename `TRANSACTIONAL_ACCOUNT_FLAG` to `TRANSACTIONAL_ACCOUNT_YN_FLAG`.
6. Set create date and last update date to the session start time, not to a value from the file.
7. Write `STG2_DIM_ALM_LCR_PRODUCT`. Every visible target column is nullable and marked not a key. `DEPOSIT_TYPE` is on the source and is not written by this mapping.

dbt model: `stg2_dim_alm_lcr_product`.

A second mapping name, `m_INSERT_DIM_CODE_VALUES_DEPOSIT_TYPE`, starts later in the same file, reading `STG1_ALM_PRODUCT_LCR_FILE`. Its target was not in frame, so there is no model for it.

## wf_MONTHLY_BPO_FILES_STG1_parent.txt and wf_MONTHLY_BPO_FILES_DIMENSIONS.txt

Each file is 28 lines and was fully on screen. Both contain the same mapping, `m_NULL_PROCESS`.

A flat file `DUMMY_IN` (`FILE NAME: NO`) has one string column, `DUMMY_FIELD`. An expression copies that column into flat file `DUMMY_OUT` (`FILE NAME: Not Specified`). There is no SQL, no join, and no filter. Nothing is a key.

This does not load a fact or a dimension. It is a placeholder so a parent workflow has a session to run. dbt model: `null_process`, one model for both files.

## wf_MONTHLY_BPO_FILES_STG1.txt

309 lines. Only the top was readable. Mapping `m_DROP_AND_ADD_PARTITIONS`.

It reads a flat file `PARTITIONED_TABLES` (`FILE NAME: NO`) with table name, load frequency, number of partitions, and owner. The expression cleans those values: trim and uppercase the names, turn a missing or below-1 partition count into 1, and set the partition date to today with no time. A filter keeps rows whose load frequency is a daily, weekly, or monthly code and whose table name and owner are not empty. The exact `INSTR` text was fuzzy, so the model treats D, W, and M as the three codes named in the comment.

The place those rows go, and the actual drop and add of partitions, was below the frame. The model `partitioned_tables_clean` stops at the visible check. It does not drop or create partitions.

## What is still not identified

- Fact table name: not identified in any file.
- Workflow name inside the text: not identified. The files start at `MAPPING`, not at a `WORKFLOW` element. The `.txt` file names are the export names, not a confirmed workflow name.
- `wf_DIM_ALM_IRR_PRODUCT.txt` was an open tab. Its contents were not shown.
- A second video of `wf_DIM_ALM_LCR_PRODUCT.txt` repeated the same first mapping and did not scroll further.
