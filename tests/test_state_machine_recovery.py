"""Checks the recovery paths added to the daily-load state machine.

Run with: python tests/test_state_machine_recovery.py
"""

from __future__ import annotations

import json
from pathlib import Path


ASL_PATH = Path(__file__).resolve().parents[1] / "docs" / "daily-source-load-with-validation.asl.json"


def check(condition: bool, message: str) -> None:
    if not condition:
        raise AssertionError(message)


def targets(state: dict) -> list[str]:
    found = []
    if state.get("Next"):
        found.append(state["Next"])
    if state.get("Default"):
        found.append(state["Default"])
    for choice in state.get("Choices", []):
        if choice.get("Next"):
            found.append(choice["Next"])
    for catch in state.get("Catch", []):
        if catch.get("Next"):
            found.append(catch["Next"])
    return found


def test_graph_and_full_run_are_unchanged() -> None:
    asl = json.loads(ASL_PATH.read_text())
    states = asl["States"]
    check(asl["TimeoutSeconds"] == 14400, "the four-hour Standard-workflow limit stays")
    check(asl["StartAt"] == "InitializeConstants", "the machine still starts at the constants")
    missing = [
        (name, target)
        for name, state in states.items()
        for target in targets(state)
        if target not in states
    ]
    check(missing == [], f"dangling transitions: {missing}")
    seen: set[str] = set()
    stack = [asl["StartAt"]]
    while stack:
        name = stack.pop()
        if name in seen:
            continue
        seen.add(name)
        stack.extend(targets(states[name]))
    check(seen == set(states), f"unreachable states: {sorted(set(states) - seen)}")

    check(states["RouteExecutionRequest"]["Default"] == "AssignFullExecution", "no mode means a full run")
    check(states["AssignFullExecution"]["Assign"]["stopAfter"] == "NONE", "a full run does not stop early")
    check(states["AssignFullExecution"]["Next"] == "TriggerFileFreshnessJob", "a full run still starts with file freshness")
    check(states["ContinueAfterFileFreshness"]["Default"] == "TriggerGlueJob", "file freshness still continues to ingestion")
    check(states["ContinueAfterValidation"]["Default"] == "InvokeSnowflakeRootTask", "validation still continues to the root task")
    check(states["TriggerGlueJob"]["Catch"][0]["Next"] == "ValidateGlueErrorCause", "a Glue failure still sends the existing email")
    check(states["TriggerFileFreshnessJob"]["Catch"][0]["Next"] == "ValidateFileFreshnessErrorCause", "a freshness failure still sends the existing email")


def test_recovery_is_metadata_driven() -> None:
    asl = json.loads(ASL_PATH.read_text())
    states = asl["States"]
    statement = states["LoadRecoveryPlan"]["Parameters"]["RequestBody"]["statement.$"]
    for name in ("JOB_CONFIG", "JOB_LOG", "OBJECT_VALIDATION_LOG", "EDH_TASK_DAG_LOG", "LAST_SUCCESS"):
        check(name in statement, f"recovery query reads {name}")
    for hardcoded in ("S3_TO_BRONZE", "BRONZE_TO_SILVER", "SILVER_TO_GOLD", "FISERV", "LMS"):
        check(hardcoded not in statement, f"{hardcoded} is hardcoded in the recovery query")
    check("ORDER BY LOG_TIMESTAMP ASC" in statement, "resume picks the earliest failure after the last success")
    selected = states["InvokeSelectedTask"]["Parameters"]["RequestBody"]["statement.$"]
    check("$resumeTaskName" in selected, "the resumed task name comes from the metadata row")
    check(states["RouteByRecoveryPlan"]["Default"] == "PrepareRecoveryRejectedNotification", "an unknown stage does not start a load")
    check(states["GetPriorSuccessfulJobRuns"]["Next"] == "EvaluateIngestionJobRuns", "a validation retry reads the prior successful load")
    check("START_TIME >=" not in states["GetPriorSuccessfulJobRuns"]["Parameters"]["RequestBody"]["statement.$"], "the prior-load lookup is not limited to this execution")


def main() -> None:
    tests = [test_graph_and_full_run_are_unchanged, test_recovery_is_metadata_driven]
    for test in tests:
        test()
        print(f"passed {test.__name__}")
    print(f"{len(tests)} checks passed")


if __name__ == "__main__":
    main()
