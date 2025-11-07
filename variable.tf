variable "prefix" {
    default = "Greekgod"
    type = string  
}

variable "subscription_id" {
  description = "The Azure Subscription ID"
  type        = string
  sensitive   = true  # This will mark the variable as sensitive to avoid showing it in logs or plan output
}
