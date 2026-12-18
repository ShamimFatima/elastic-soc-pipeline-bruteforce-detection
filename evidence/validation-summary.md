# Elasticsearch SOC Engineer — Lab Validation

Validation result: PASS=11 FAIL=0

| Check | Result |
|---|---|
| Elasticsearch reachable | PASS |
| Kibana available | PASS |
| Five lab containers running | PASS |
| SOC documents indexed | PASS |
| SSH failure events ingested | PASS |
| Auditd events ingested | PASS |
| SSH brute-force EQL sequence matches | PASS |
| Required SSH EQL rule enabled | PASS |
| SSH EQL alerts generated | PASS |
| Required sudoers rule enabled | PASS |
| Sudoers modification alerts generated | PASS |

## Additional challenge

- SSH threshold detection rule enabled: PASS
- SSH threshold alerts generated: PASS

## Observed counts

- SOC documents: 28,449
- SSH failures: 18
- Auditd events: 28,269
- SSH EQL alerts: 5
- Sudoers alerts: 9
- Threshold alerts: 2
