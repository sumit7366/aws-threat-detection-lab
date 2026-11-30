# Incident Response Runbook

## 1. Confirm the GuardDuty finding

Open GuardDuty and verify the finding type, source IP, target instance ID, and detection time.

## 2. Review Lambda isolation

Check CloudWatch Logs for the `IsolateThreatInstance` invocation. Confirm that the instance was tagged `Quarantine=True`.

## 3. Investigate safely

Create an external snapshot or forensic procedure before making destructive changes. Preserve relevant CloudTrail and GuardDuty evidence.

## 4. Restore the instance

Restore only through an approved change process after security validation. Remove the quarantine tag and review security group rules before reopening network access.
