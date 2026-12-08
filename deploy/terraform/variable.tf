variable "aws_access_key_id" {}
variable "aws_secret_access_key" {
  sensitive = true
}
variable "sonar_token" {
  sensitive = true
}

variable "db_user" {}
variable "db_password" {
  sensitive = true
}
variable "db_database" {
  default = "corecheck"
}
<<<<<<< HEAD
variable "ssh_private_key_file" {}
variable "ssh_pubkey" {}
=======
variable "db_sslmode" {
  default = "require"
}
>>>>>>> origin/master

variable "dns_name" {
  default = "corecheck.dev"
}

variable "github_token" {}
<<<<<<< HEAD
variable "datadog_api_key" {
  sensitive = true
=======
variable "datadog_api_key" {}

variable "alert_email" {
  description = "Email address to receive CloudWatch alert notifications"
  type        = string
}

variable "telegram_bot_token" {
  description = "Telegram bot token for alert notifications. Leave empty to disable."
  type        = string
  default     = ""
  sensitive   = true
}

variable "telegram_chat_id" {
  description = "Telegram chat ID to send alert notifications to."
  type        = string
  default     = ""
>>>>>>> origin/master
}
