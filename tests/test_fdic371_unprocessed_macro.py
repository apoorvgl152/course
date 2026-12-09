"""Logic checks for the FDIC371 unprocessed-silver macro.

These checks do not connect to Snowflake. They prove the SQL shape and the
same join pattern on a local engine.
"""

import re
import unittest
from datetime import date
from pathlib import Path

import duckdb

ROOT = Path(__file__).resolve().parents[1]
MACRO = (ROOT / "edh_gold/macros/get_latest_unprocessed_silver_records.sql").read_text()
MODEL = (
    ROOT / "edh_gold/models/marts/fdic/gold_txg_rpt_fdic371_qfc_cntrprt_nt.sql"
).read_text()


class MacroShapeTests(unittest.TestCase):
    def test_macro_does_not_use_a_correlated_max_subquery(self):
        sql = re.sub(r"\{#-[\s\S]*?-#\}", "", MACRO)
        self.assertNotRegex(
            sql,
            re.compile(r"where[\s\S]{0,200}select\s+max\s*\(", re.IGNORECASE),
        )
        self.assertIn("silver_max_load", MACRO)
        self.assertIn("target_max_load", MACRO)
        self.assertIn("left join target_max_load", MACRO)

    def test_model_keeps_both_source_dates_and_the_common_date(self):
        self.assertIn("POSITION_ETL_LOAD_DATE", MODEL)
        self.assertIn("VALUATION_ETL_LOAD_DATE", MODEL)
        self.assertIn("greatest(p.ETL_LOAD_DATE, v.ETL_LOAD_DATE) as ETL_LOAD_DATE", MODEL)
        self.assertIn("apply_target_filter=false", MODEL)
        self.assertIn("SLV_POSITIONLVL_371_CHATHAM", MODEL)
        self.assertIn("SLV_VALUATION_HEDGES_CHATHAM", MODEL)

    def test_unconfirmed_business_columns_are_not_selected(self):
        select_tail = MODEL.split("select", 1)[-1]
        final_select = MODEL.rsplit("select", 1)[-1]
        for column in (
            "LEGAL_ENTITY_IDENTIFIER",
            "TERMINATION_VALUE",
            "CURRENT_COUNTERPARTY",
            "PRODUCT",
        ):
            self.assertNotIn(column, final_select)
            self.assertIn(column, MODEL)


class IncrementalPatternTests(unittest.TestCase):
    def setUp(self):
        self.con = duckdb.connect()
        self.con.execute(
            """
            create table position (
                chatham_reference_number varchar,
                etl_load_date date
            );
            create table valuation (
                chatham_reference_number varchar,
                etl_load_date date
            );
            create table gold (
                chatham_reference_number varchar,
                position_etl_load_date date,
                valuation_etl_load_date date,
                etl_load_date date
            );
            """
        )
        self.con.execute(
            """
            insert into position values
                ('A', date '2026-01-01'),
                ('A', date '2026-02-01'),
                ('B', date '2026-02-01');
            insert into valuation values
                ('A', date '2026-01-15'),
                ('A', date '2026-03-01'),
                ('B', date '2026-02-01');
            """
        )

    def _load(self, incremental: bool):
        gold_filter = ""
        if incremental:
            gold_filter = """
            left join (
                select
                    chatham_reference_number as business_key,
                    max(position_etl_load_date) as max_position_etl_load_date,
                    max(valuation_etl_load_date) as max_valuation_etl_load_date
                from gold
                group by chatham_reference_number
            ) as already_loaded
                on already_loaded.business_key = joined.chatham_reference_number
            where already_loaded.business_key is null
               or joined.position_etl_load_date > already_loaded.max_position_etl_load_date
               or joined.valuation_etl_load_date > already_loaded.max_valuation_etl_load_date
            """
        return self.con.execute(
            f"""
            with silver_max_position as (
                select chatham_reference_number as business_key, max(etl_load_date) as max_etl_load_date
                from position group by 1
            ),
            src_position as (
                select src.*
                from position as src
                inner join silver_max_position
                    on silver_max_position.business_key = src.chatham_reference_number
                   and silver_max_position.max_etl_load_date = src.etl_load_date
            ),
            silver_max_valuation as (
                select chatham_reference_number as business_key, max(etl_load_date) as max_etl_load_date
                from valuation group by 1
            ),
            src_valuation as (
                select src.*
                from valuation as src
                inner join silver_max_valuation
                    on silver_max_valuation.business_key = src.chatham_reference_number
                   and silver_max_valuation.max_etl_load_date = src.etl_load_date
            ),
            source_join as (
                select
                    p.chatham_reference_number,
                    p.etl_load_date as position_etl_load_date,
                    v.etl_load_date as valuation_etl_load_date,
                    greatest(p.etl_load_date, v.etl_load_date) as etl_load_date
                from src_position as p
                inner join src_valuation as v
                    on p.chatham_reference_number = v.chatham_reference_number
            )
            select joined.*
            from source_join as joined
            {gold_filter}
            order by 1
            """
        ).fetchall()

    def test_empty_gold_returns_the_latest_joined_row_for_each_key(self):
        rows = self._load(incremental=False)
        self.assertEqual(
            rows,
            [
                ("A", date(2026, 2, 1), date(2026, 3, 1), date(2026, 3, 1)),
                ("B", date(2026, 2, 1), date(2026, 2, 1), date(2026, 2, 1)),
            ],
        )

    def test_second_run_appends_only_a_newer_source_date(self):
        for row in self._load(incremental=False):
            self.con.execute("insert into gold values (?, ?, ?, ?)", list(row))
        self.assertEqual(self._load(incremental=True), [])
        self.con.execute(
            "insert into position values ('A', date '2026-04-01')"
        )
        self.assertEqual(
            self._load(incremental=True),
            [("A", date(2026, 4, 1), date(2026, 3, 1), date(2026, 4, 1))],
        )


if __name__ == "__main__":
    unittest.main()
