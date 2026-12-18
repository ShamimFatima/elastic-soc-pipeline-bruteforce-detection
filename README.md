# Containerized Elasticsearch SOC Pipeline

A hands-on Security Operations Center (SOC) lab using Elasticsearch,
Kibana, Filebeat, Logstash, Docker, Linux auditd and SSH telemetry.

## Architecture

- Elasticsearch 8.14.3 — security event storage and search
- Kibana 8.14.3 — detection rules and alert investigation
- Filebeat 8.14.3 — log collection
- Logstash — event processing and ingestion
- Linux victim container — SSH authentication and sudoers monitoring
- Host auditd — container-side sudoers modification telemetry

## Detection Engineering

- SSH brute-force EQL sequence detection
- SSH brute-force threshold detection grouped by source IP
- Sudoers modification detection using audit telemetry
- Elasticsearch Query DSL and ES|QL investigations
- Kibana detection rules and alert generation

## Validation Results

- Main lab validation: PASS 11 / FAIL 0
- SSH failure events indexed: 18
- Auditd events indexed: 28,269 (at validation time)
- SSH EQL alerts generated: 5
- Sudoers modification alerts generated: 9
- SSH threshold alerts generated: 2

## Project Structure

- `docker-compose.yml` — container orchestration
- `filebeat/` — Filebeat configuration
- `logstash/pipeline/` — Logstash processing pipeline
- `queries/` — EQL, ES|QL, KQL and threshold query examples
- `victim/` — victim container build and startup configuration

## Setup

1. Install Docker and Docker Compose.
2. Create a local `.env` file using the required environment variables.
3. Review `docker-compose.yml` and the configuration files.
4. Start the stack with `docker compose up -d`.
5. Configure host auditd according to your Linux environment.
6. Generate controlled SSH authentication test events.
7. Inspect detections and alerts in Kibana.

Never commit `.env`, private keys, credentials, or raw security logs.

## Note

This repository contains lab configuration and detection examples.
The validation figures above document the completed lab run and are
not guaranteed to remain the same in a fresh deployment.
