# Monthly billing budget for one project.
# No notification channel is set, so Google emails the billing account's
# administrators (Billing Admins / Users) when a threshold is crossed.
# A budget only ALERTS; it never stops or caps spending.
resource "google_billing_budget" "this" {
  billing_account = var.billing_account
  display_name    = var.display_name

  budget_filter {
    projects = ["projects/${var.project_number}"]
  }

  amount {
    specified_amount {
      # currency_code omitted: uses the billing account's currency
      units = tostring(var.monthly_amount)
    }
  }

  # Alerts on actual spend
  dynamic "threshold_rules" {
    for_each = var.thresholds
    content {
      threshold_percent = threshold_rules.value
    }
  }

  # Early warning: Google forecasts you will exceed the full budget this month
  threshold_rules {
    threshold_percent = 1.0
    spend_basis       = "FORECASTED_SPEND"
  }
}
