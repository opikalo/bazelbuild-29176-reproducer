jq -r '
  select(.buildMetrics? and .buildMetrics.actionSummary?) |
  .buildMetrics.actionSummary |
  {
    actionsCreated,
    actionsExecuted
  }
' /tmp/bep.json
