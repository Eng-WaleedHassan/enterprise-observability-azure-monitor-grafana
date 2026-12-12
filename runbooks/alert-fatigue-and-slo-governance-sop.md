# Alert Fatigue Reduction & SLO Governance SOP

1. Every alert must map to an actionable runbook; informational telemetry belongs on Grafana dashboards, never paging channels.
2. Always use **Alert Processing Rules** to suppress scheduled maintenance windows instead of disabling alert definitions manually.
3. Review top 10 noisiest alerts monthly and raise thresholds or add `for: 10m` sustained-duration guards.
