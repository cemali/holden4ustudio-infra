variable "billing_account" {
  description = "Billing account ID (without the billingAccounts/ prefix)."
  type        = string
}

variable "project_number" {
  description = "Project NUMBER (not ID) the budget watches."
  type        = string
}

variable "display_name" {
  description = "Budget name shown in the Billing console."
  type        = string
}

variable "monthly_amount" {
  description = "Monthly budget in whole units of the billing account's currency."
  type        = number

  validation {
    condition     = var.monthly_amount > 0 && floor(var.monthly_amount) == var.monthly_amount
    error_message = "monthly_amount must be a positive whole number."
  }
}

variable "thresholds" {
  description = "Fractions of the budget (actual spend) that trigger an email."
  type        = list(number)
  default     = [0.5, 0.9, 1.0]
}
