variable "region" {
  description = "Region for the bucket, the form function, the table and email."
  type        = string
  default     = "ap-southeast-2"
}

variable "domain" {
  description = "The site's domain, without www."
  type        = string
  default     = "twoonefour.com.au"
}

variable "notify_email" {
  description = "Where contact-form messages and sign-up notices are sent. AWS emails it a verification link once."
  type        = string
}

variable "github_repo" {
  description = "owner/name of the GitHub repository allowed to deploy, e.g. shahbm08/TwoOneFour."
  type        = string
}

variable "create_github_oidc_provider" {
  description = "Set true only if this AWS account has no GitHub Actions OIDC provider yet. The MaisonGambu deploy already created one."
  type        = bool
  default     = false
}

# Business email (Zoho Mail): see mail.tf. Copy the values from Zoho's admin
# console. Leave zoho_mx empty to create no mail records.
variable "zoho_mx" {
  description = "Zoho's mail servers in priority order, e.g. [\"mx.zoho.com.au\", \"mx2.zoho.com.au\", \"mx3.zoho.com.au\"]. They get priorities 10, 20 and 50."
  type        = list(string)
  default     = []
  validation {
    condition     = length(var.zoho_mx) <= 3
    error_message = "Zoho gives at most three MX hosts."
  }
}

variable "zoho_spf_include" {
  description = "The include: domain from Zoho's SPF record, e.g. zoho.com.au."
  type        = string
  default     = "zoho.com"
}

variable "zoho_verification" {
  description = "Zoho's domain ownership TXT value, e.g. zoho-verification=zb12345678.zmverify.zoho.com.au."
  type        = string
  default     = ""
}

variable "zoho_dkim_selector" {
  description = "The selector Zoho shows for DKIM (the part before ._domainkey), e.g. zmail."
  type        = string
  default     = ""
}

variable "zoho_dkim_value" {
  description = "Zoho's DKIM TXT value, starting v=DKIM1; k=rsa; p=..."
  type        = string
  default     = ""
}
